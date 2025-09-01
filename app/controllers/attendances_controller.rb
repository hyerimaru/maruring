class AttendancesController < ApplicationController
  def create
    @attendance = Attendance.new(attendance_params)
    if @attendance.save
      redirect_to root_path, notice: "참석 정보가 저장되었습니다!"
    else
      redirect_to root_path, alert: "저장 실패"
    end
  end

  private
  def attendance_params
    params.require(:attendance).permit(:name, :email)
  end
end