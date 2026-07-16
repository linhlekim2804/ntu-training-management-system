import { useCallback, useEffect, useMemo, useState } from 'react'
import { apiGet, apiPost } from '@/api/core/request'
import { useAlert } from '@/components/alert'
import { Button } from '@/components/button'
import { Input } from '@/components/input'
import { Select } from '@/components/select'
import { formatDisplayDateTime } from '@/utils/dateFormat'
import '../configuration/AdminConfigurationPage.css'
import './AdminGradeInputPeriodPage.css'

type AcademicTerm = { id: number; nam_hoc_id: number; nam_hoc?: string; hoc_ky: string }
type AcademicYear = { id: number; nam_hoc: string; hoc_kys?: AcademicTerm[] }
type AcademicTermsResponse = { nam_hocs: AcademicYear[]; current_academic_term: AcademicTerm | null }

type GradePeriod = {
  id: number
  hoc_ky_id: number
  starts_at?: string | null
  ends_at?: string | null
  status: 'open' | 'closed'
  term?: { nam_hoc?: string | null; hoc_ky?: string | null } | null
}

type PeriodsResponse = { data: GradePeriod[] }

const formatDateTime = (value?: string | null) => formatDisplayDateTime(value || '') || '-'

const messageFromError = (error: unknown, fallback: string) => (
  typeof error === 'object' && error && 'message' in error && typeof error.message === 'string'
    ? error.message
    : fallback
)

export default function AdminGradeInputPeriodPage() {
  const { showAlert } = useAlert()
  const [years, setYears] = useState<AcademicYear[]>([])
  const [periods, setPeriods] = useState<GradePeriod[]>([])
  const [yearId, setYearId] = useState('')
  const [semester, setSemester] = useState('')
  const [startDate, setStartDate] = useState('')
  const [startTime, setStartTime] = useState('')
  const [endDate, setEndDate] = useState('')
  const [endTime, setEndTime] = useState('')
  const [isLoading, setIsLoading] = useState(true)
  const [isSaving, setIsSaving] = useState(false)
  const [weightStartDate, setWeightStartDate] = useState('')
  const [weightStartTime, setWeightStartTime] = useState('')
  const [weightEndDate, setWeightEndDate] = useState('')
  const [weightEndTime, setWeightEndTime] = useState('')
  const [isSavingWeight, setIsSavingWeight] = useState(false)

  const availableSemesters = useMemo(() => (
    years.find((year) => String(year.id) === yearId)?.hoc_kys ?? []
  ), [yearId, years])

  const selectedTermId = availableSemesters.find((term) => String(term.hoc_ky) === semester)?.id
  const startsAt = startDate && startTime ? `${startDate}T${startTime}` : ''
  const endsAt = endDate && endTime ? `${endDate}T${endTime}` : ''

  const loadData = useCallback(async () => {
    setIsLoading(true)
    try {
      const [termResponse, periodResponse, weightResponse] = await Promise.all([
        apiGet<AcademicTermsResponse>('/admin/academic-terms'),
        apiGet<PeriodsResponse>('/admin/grade-input-periods'),
        apiGet<{ data: { starts_at?: string | null; ends_at?: string | null } }>('/admin/grade-weight-edit-window'),
      ])

      const nextYears = termResponse.nam_hocs ?? []
      const current = termResponse.current_academic_term

      setYears(nextYears)
      setPeriods(periodResponse.data ?? [])
      if (current) {
        setYearId(String(current.nam_hoc_id))
        setSemester(String(current.hoc_ky))
      }

      if (weightResponse.data) {
        const { starts_at, ends_at } = weightResponse.data
        if (starts_at) {
          const parts = starts_at.split('T')
          setWeightStartDate(parts[0] || '')
          setWeightStartTime(parts[1]?.slice(0, 5) || '')
        }
        if (ends_at) {
          const parts = ends_at.split('T')
          setWeightEndDate(parts[0] || '')
          setWeightEndTime(parts[1]?.slice(0, 5) || '')
        }
      }
    } catch (error) {
      showAlert({
        title: 'Không tải được dữ liệu',
        message: messageFromError(error, 'Vui lòng kiểm tra backend.'),
        variant: 'error',
      })
    } finally {
      setIsLoading(false)
    }
  }, [showAlert])

  useEffect(() => {
    void loadData()
  }, [loadData])

  const resetTimeFields = () => {
    setStartDate('')
    setStartTime('')
    setEndDate('')
    setEndTime('')
  }

  const handleSave = async () => {
    if (!selectedTermId || !startsAt || !endsAt) {
      showAlert({ title: 'Thiếu thông tin', message: 'Vui lòng chọn học kỳ và thời gian bắt đầu/kết thúc.', variant: 'error' })
      return
    }

    if (new Date(endsAt) <= new Date(startsAt)) {
      showAlert({ title: 'Thời gian không hợp lệ', message: 'Thời điểm kết thúc phải sau thời điểm bắt đầu.', variant: 'error' })
      return
    }

    setIsSaving(true)
    try {
      const payload = {
        hoc_ky_id: Number(selectedTermId),
        starts_at: startsAt,
        ends_at: endsAt,
        status: 'open',
      }

      await apiPost('/admin/grade-input-periods', payload)

      showAlert({
        title: 'Đã cấu hình',
        message: 'Giảng viên chỉ nhập điểm được trong khoảng thời gian vừa mở.',
        variant: 'success',
      })
      resetTimeFields()
      await loadData()
    } catch (error) {
      showAlert({ title: 'Không lưu được', message: messageFromError(error, 'Vui lòng thử lại.'), variant: 'error' })
    } finally {
      setIsSaving(false)
    }
  }

  const handleSaveWeightWindow = async () => {
    const wStartsAt = weightStartDate && weightStartTime ? `${weightStartDate}T${weightStartTime}` : ''
    const wEndsAt = weightEndDate && weightEndTime ? `${weightEndDate}T${weightEndTime}` : ''

    if (!wStartsAt || !wEndsAt) {
      showAlert({ title: 'Thiếu thông tin', message: 'Vui lòng nhập đầy đủ ngày và giờ cho khoảng thời gian đổi hệ số.', variant: 'error' })
      return
    }

    if (new Date(wEndsAt) <= new Date(wStartsAt)) {
      showAlert({ title: 'Thời gian không hợp lệ', message: 'Thời điểm kết thúc phải sau thời điểm bắt đầu.', variant: 'error' })
      return
    }

    setIsSavingWeight(true)
    try {
      await apiPost('/admin/grade-weight-edit-window', {
        starts_at: wStartsAt,
        ends_at: wEndsAt,
        enabled: true,
      })

      showAlert({
        title: 'Đã lưu thời gian hệ số',
        message: 'Giảng viên chỉ cập nhật hệ số loại điểm được trong khoảng thời gian vừa thiết lập.',
        variant: 'success',
      })
      await loadData()
    } catch (error) {
      showAlert({ title: 'Không lưu được', message: messageFromError(error, 'Vui lòng thử lại.'), variant: 'error' })
    } finally {
      setIsSavingWeight(false)
    }
  }

  return (
    <main className="ac-main">
      <section className="ac-section">
        <div className="ac-section-header">
          <h2 className="ac-section-title">Quản lý điểm</h2>
          <p className="ac-section-desc">Cấu hình thời gian nhập điểm cho giảng viên theo năm học và học kỳ.</p>
        </div>

        <div className="ac-card">
          <form onSubmit={(event) => { event.preventDefault(); void handleSave() }}>
            <div className="ac-form-grid">
              <div className="ac-form-group">
                <label className="ac-label">Năm học</label>
                <Select
                  className="ac-select"
                  value={yearId}
                  disabled={isLoading}
                  onChange={(event) => { setYearId(event.target.value); setSemester('') }}
                  options={[
                    { label: 'Chọn năm học', value: '' },
                    ...years.map((year) => ({ label: year.nam_hoc, value: String(year.id) })),
                  ]}
                />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Học kỳ</label>
                <Select
                  className="ac-select"
                  value={semester}
                  disabled={isLoading}
                  onChange={(event) => setSemester(event.target.value)}
                  options={[
                    { label: 'Chọn học kỳ', value: '' },
                    ...availableSemesters.map((term) => ({ label: `Học kỳ ${term.hoc_ky}`, value: String(term.hoc_ky) })),
                  ]}
                />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Ngày bắt đầu</label>
                <Input type="date" className="ac-input" value={startDate} onChange={(event) => setStartDate(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Giờ bắt đầu</label>
                <Input type="time" className="ac-input" value={startTime} onChange={(event) => setStartTime(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Ngày kết thúc</label>
                <Input type="date" className="ac-input" value={endDate} min={startDate || undefined} onChange={(event) => setEndDate(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Giờ kết thúc</label>
                <Input type="time" className="ac-input" value={endTime} min={startDate && endDate === startDate ? startTime : undefined} onChange={(event) => setEndTime(event.target.value)} />
              </div>
            </div>

            <div className="ac-form-actions">
              <Button type="submit" className="ac-btn-save" disabled={isSaving || isLoading}>
                {isSaving ? 'Đang lưu...' : 'Mở nhập điểm'}
              </Button>
            </div>
          </form>

          <div className="agp-period-table-wrap">
            <table className="agp-period-table">
              <thead>
                <tr>
                  <th>Học kỳ</th>
                  <th>Bắt đầu</th>
                  <th>Kết thúc</th>
                </tr>
              </thead>
              <tbody>
                {periods.map((period) => (
                  <tr key={period.id}>
                    <td>{period.term?.nam_hoc} - Học kỳ {period.term?.hoc_ky}</td>
                    <td>{formatDateTime(period.starts_at)}</td>
                    <td>{formatDateTime(period.ends_at)}</td>
                  </tr>
                ))}
                {!isLoading && periods.length === 0 && (
                  <tr>
                    <td colSpan={3} className="agp-period-empty">Chưa có thời gian nhập điểm.</td>
                  </tr>
                )}
              </tbody>
            </table>
          </div>
        </div>

        <div className="ac-card" style={{ marginTop: '24px' }}>
          <div className="ac-section-header" style={{ marginBottom: '16px', borderBottom: '1px solid #e5e7eb', paddingBottom: '8px' }}>
            <h3 style={{ fontSize: '18px', fontWeight: 600, color: '#111827' }}>Thời gian cấu hình trọng số (hệ số) điểm</h3>
            <p className="ac-section-desc">Cấu hình khoảng thời gian riêng cho phép giảng viên thay đổi trọng số (hệ số) điểm của lớp học phần.</p>
          </div>

          <form onSubmit={(event) => { event.preventDefault(); void handleSaveWeightWindow() }}>
            <div className="ac-form-grid">
              <div className="ac-form-group">
                <label className="ac-label">Ngày bắt đầu</label>
                <Input type="date" className="ac-input" value={weightStartDate} onChange={(event) => setWeightStartDate(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Giờ bắt đầu</label>
                <Input type="time" className="ac-input" value={weightStartTime} onChange={(event) => setWeightStartTime(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Ngày kết thúc</label>
                <Input type="date" className="ac-input" value={weightEndDate} min={weightStartDate || undefined} onChange={(event) => setWeightEndDate(event.target.value)} />
              </div>

              <div className="ac-form-group">
                <label className="ac-label">Giờ kết thúc</label>
                <Input type="time" className="ac-input" value={weightEndTime} min={weightStartDate && weightEndDate === weightStartDate ? weightStartTime : undefined} onChange={(event) => setWeightEndTime(event.target.value)} />
              </div>
            </div>

            <div className="ac-form-actions">
              <Button type="submit" className="ac-btn-save" disabled={isSavingWeight || isLoading}>
                {isSavingWeight ? 'Đang lưu...' : 'Lưu thời gian cấu hình hệ số'}
              </Button>
            </div>
          </form>
        </div>
      </section>
    </main>
  )
}
