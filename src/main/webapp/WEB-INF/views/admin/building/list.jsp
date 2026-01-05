<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="buildingListURL" value="/admin/building-list"/>
<c:set var="BuildingAPI" value="/api/building"/>
<html>
<head>
    <title>Danh sách tòa nhà</title>
</head>
<body>
<div class="main-content" id="main-content">
    <div class="main-content">
        <div class="main-content-inner">
            <div class="breadcrumbs" id="breadcrumbs">
                <script type="text/javascript">
                    try{ace.settings.check('breadcrumbs' , 'fixed')}catch(e){}
                </script>

                <ul class="breadcrumb">
                    <li>
                        <i class="ace-icon fa fa-home home-icon"></i>
                        <a href="#">Home</a>
                    </li>
                    <li class="active">Dashboard</li>
                </ul><!-- /.breadcrumb -->


            </div>

            <div class="page-content">
                <div class="page-header">
                    <h1>
                        Dashboard
                        <small>
                            <i class="ace-icon fa fa-angle-double-right"></i>
                            overview &amp; stats
                        </small>
                    </h1>
                </div><!-- /.page-header -->
                <div class="row">
                    <!-- Form tìm kiếm -->
                    <div class="col-xs-12">
                        <div class="widget-box ui-sortable-handle">
                            <div class="widget-header">
                                <h5 class="widget-title">Tìm kiếm</h5>

                                <div class="widget-toolbar">



                                    <a href="#" data-action="collapse">
                                        <i class="ace-icon fa fa-chevron-up"></i>
                                    </a>


                                </div>
                            </div>

                            <div class="widget-body" style="font-family: 'Times New Roman', Times, serif;">
                                <div class="widget-main">
                                    <form:form id="listForm" modelAttribute="modelSearch" action="${buildingListURL}" method="get">
                                     <div class = "row">
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-6">
                                                    <div>
                                                        <label class = "name">Tên tòa nhà</label>
<%--                                                        <input type="text" class = "form-control" name="name" value="${modelSearch.name}">--%>
                                                        <form:input class = "form-control" path="name"/>
                                                    </div>

                                                </div>
                                                <div>
                                                    <div class="col-xs-6">
                                                        <label class = "name">Diện tích sàn</label>
<%--                                                        <input type="number" class = "form-control" name="floorArea" value="${modelSearch.floorArea}">--%>
                                                        <form:input class = "form-control" path="floorArea"/>
                                                    </div>
                                                </div>
                                            </div>
                                            </div>
                                            <div class="form-group">
                                                <div class="col-xs-12">
                                                    <div>
                                                        <div class="col-xs-2">
                                                            <label class = "name">Quận hiện có</label>
                                                            <form:select class = "form-control" path="district">
                                                                <form:option value="">---Chọn Quận---</form:option>
                                                                <form:options items="${districts}"/>
                                                            </form:select>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-5">
                                                            <label class = "name">Phường</label>
<%--                                                            <input type="text" class = "form-control" name="ward" value="${modelSearch.ward}">--%>
                                                            <form:input class = "form-control" path="ward"/>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-5">
                                                            <label class = "name">Đường</label>
<%--                                                            <input type="text" class = "form-control" name="street" value="${modelSearch.street}">--%>
                                                            <form:input class = "form-control" path="street"/>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="form-group">
                                                <div class="col-xs-12">
                                                    <div>
                                                        <div class="col-xs-4">
                                                            <label class = "name">Số tầng hầm</label>
<%--                                                            <input type="number" class = "form-control" name="numberOfBasement" value="">--%>
                                                            <form:input class = "form-control" path="numberOfBasement"/>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-4">
                                                            <label class = "name">Hướng</label>
<%--                                                            <input type="text" class = "form-control" name="direction" value="">--%>
                                                            <form:input class = "form-control" path="direction"/>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-4">
                                                            <label class = "name">Hạng</label>
<%--                                                            <input type="text" class = "form-control" name="level" value="">--%>
                                                            <form:input class = "form-control" path="level"/>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>
                                            <div class="form-group">
                                                   <div class="col-xs-12">
                                                    <div>
                                                        <div class="col-xs-3">
                                                            <label class = "name">Diện tích từ</label>
<%--                                                            <input type="number" class = "form-control" name="areaFrom" value="">--%>
                                                            <form:input class = "form-control" path="areaFrom"/>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <div class="col-xs-3">
                                                            <label class = "name">Diện tích đến</label>
<%--                                                            <input type="number" class = "form-control" name="areaTo" value="">--%>
                                                            <form:input class = "form-control" path="areaTo"/>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <div class="col-xs-3">
                                                            <label class = "name">Giá thuê từ</label>
<%--                                                            <input type="number" class = "form-control" name="rentPriceFrom" value="">--%>
                                                            <form:input class = "form-control" path="rentPriceFrom"/>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <div class="col-xs-3">
                                                            <label class = "name">Giá thuê đến</label>
<%--                                                            <input type="number" class = "form-control" name="rentPriceTo" value="">--%>
                                                            <form:input class = "form-control" path="rentPriceTo"/>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <div class="col-xs-12">
                                                    <div>
                                                        <div class="col-xs-4">
                                                            <label class = "name">Tên quản lý</label>
<%--                                                            <input type="text" class = "form-control" name="managerName" value="">--%>
                                                            <form:input class = "form-control" path="managerName"/>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-4">
                                                            <label class = "name">Điện thoại quản lý</label>
<%--                                                            <input type="text" class = "form-control" name="managerPhoneNumber" value="">--%>
                                                            <form:input class = "form-control" path="managerPhone"/>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <div class="col-xs-2">
                                                            <label class = "name">Chọn nhân viên phụ trách</label>
                                                            <form:select class = "form-control" path="staffId">
                                                                <form:option value="">---Chọn nhân viên---</form:option>
                                                                <form:options items="${staffs}"/>

                                                            </form:select>
                                                        </div>
                                                    </div>

                                                    <div class="col-xs-12">
                                                        <div>
                                                            <div class="col-xs-6">

                                                                     <form:checkboxes items="${typeCodes}" path="typeCode"/>


                                                            </div>
                                                        </div>

                                                    </div>
                                                    <div class="col-xs-12">
                                                        <div>
                                                            <div class="col-xs-6">
                                                                <button type="button" class="btn btn-success" id="btnSearchBuilding">
                                                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-search" viewBox="0 0 16 16">
                                                                        <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0"></path>
                                                                    </svg>
                                                                    Tìm kiếm
                                                                </button>
                                                            </div>
                                                        </div>

                                                    </div>
                                                </div>
                                            </div>



                                    </div>
                                    </form:form>

                                </div>


                            </div>
                            <div class="pull-right">
                                <a href="/admin/building-edit">
                                    <button class="btn btn-info" title="Thêm tòa nhà">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-building-add" viewBox="0 0 16 16">
                                            <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0"/>
                                            <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z"/>
                                            <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z"/>
                                        </svg>
                                    </button>
                                </a>

                                <button class="btn btn-danger" title="Xoá tòa nhà" id="btnDeleteBuilding">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-building-dash" viewBox="0 0 16 16">
                                        <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1"/>
                                        <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z"/>
                                        <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z"/>
                                    </svg>
                                </button>


                            </div>


                        </div>

                        <!-- Bảng danh sách -->
                        <div class="row">
                            <div class="col-xs-12">
                                <table id="tableList" style="margin: 3em 0 1.5em;" class="table table-striped table-bordered table-hover">
                                    <thead>
                                    <tr>
                                        <th class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" name="checkList" value="">
                                                <span class="lbl"></span>
                                            </label>
                                        </th>
                                        <th>Tên tòa nhà</th>
                                        <th>Địa chỉ</th>
                                        <th>Số tầng hầm</th>
                                        <th>Tên quản lý</th>
                                        <th>Số điện thoại quản lý</th>
                                        <th>D.Tích sàn</th>
                                        <th>D.Tích trống</th>
                                        <th>D.Tích thuê</th>
                                        <th>Phí môi giới</th>
                                        <th>Giá thuê</th>
                                        <th>Phí dịch vụ</th>
                                        <th>Thao tác</th>

                                    </tr>
                                    </thead>

                                    <tbody>
                                    <c:forEach var="item" items="${buildingList}">
                                    <tr>
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" name="checkList" value="${item.id}">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>

                                        <td>${item.name}</td>
                                        <td>${item.address}</td>
                                        <td>${item.numberOfBasement}</td>
                                        <td>${item.managerName}</td>
                                        <td>${item.managerPhone}</td>
                                        <td>${item.floorArea}</td>
                                        <td>${item.emptyArea}</td>
                                        <td>${item.rentArea}</td>
                                        <td>${item.brokerageFee}</td>
                                        <td>${item.rentPrice}</td>
                                        <td>${item.serviceFee}</td>
                                        <td>
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <button class="btn btn-xs btn-success"  title="Giao tòa nhà" onclick="assignmentBuilding(${item.id})">
                                                    <i class="ace-icon glyphicon glyphicon-align-justify"></i>
                                                </button>

                                                <a href="/admin/building-edit-${item.id}" class="btn btn-xs btn-info" title="Sửa tòa nhà">
                                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                </a>

                                                <button class="btn btn-xs btn-danger" title="Xoá tòa nhà" onclick="deleteBuilding(${item.id})">
                                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                </button>

                                            </div>


                                        </td>
                                    </tr>
                                    </c:forEach>


                                    </tbody>
                                </table>
                                <input type="hidden" id="buildingId" name="Building" value="3"/>
                            </div><!-- /.span -->
                        </div>

                    </div><!-- /.page-content -->
                </div>
            </div><!-- /.main-content -->
        </div>


        <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
            <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
        </a>
    </div><!-- /.main-content-->
</div><!-- /.main-container -->

<div class="modal fade" id="assignmentBuildingModal" role="dialog" style="font-family: 'Times New Roman', Times, serif;">
    <div class="modal-dialog">
      <!-- Modal content-->
      <div class="modal-content">
        <div class="modal-header">
          <button type="button" class="close" data-dismiss="modal">&times;</button>
          <h4 class="modal-title">Danh sách nhân viên</h4>
        </div>
        <div class="modal-body">
          <table class="table table-striped table-bordered table-hover" id="staffList">
											<thead>
												<tr>
													<th class="center">Chọn</th>
													<th>Tên nhân viên</th>

												</tr>
											</thead>

											<tbody>
<%--												<tr>--%>
<%--													<td class="center">--%>
<%--															<input type="checkbox" id="checkbox_1" value="1"/>--%>
<%--													</td>--%>

<%--													<td>Nguyễn Văn Hoàng</td>--%>

<%--												</tr>--%>
											</tbody>
										</table>
        </div>
        <div class="modal-footer">
			<button type="button" class="btn btn-default" data-dismiss="modal" id="btnassignmentBuilding">Giao tòa nhà</button>
          <button type="button" class="btn btn-default" data-dismiss="modal">Đóng</button>
        </div>
      </div>

    </div>
  </div>
<script>

    			function assignmentBuilding(buildingId){
				$('#assignmentBuildingModal').modal();
                loadBuilding(buildingId);
                $('#buildingId').val(buildingId);
			}
            function loadBuilding(buildingId){
    $.ajax({
        type: 'GET',
        url: "${BuildingAPI}/" + buildingId + "/staffs",
        contentType: 'application/json',
        success: function(response){
            var row = "";
            $.each(response.data, function (index,item){
                // SỬA LỖI Ở ĐÂY:
                var checked = item.checked ? 'checked="checked"' : '';
                row += '<tr>';
                row += '<td class="text-center"><input type="checkbox" value="' + item.staffId + '" id="checkbox_' + item.staffId + '" ' + checked + ' /></td>';
                row += '<td class="text-center">' + item.fullName + '</td>';
                row += '</tr>';
            });
            $('#staffList tbody').html(row);
        },
        error: function(response){
            console.log("failed");
            window.location.href="<c:url value="/admin/building-list?message=error"/>";
        }
    });
}
			$('#btnassignmentBuilding').click(function(e){
    e.preventDefault();
    var data = {};
    // Lấy buildingId đã được set
    data['buildingId'] = $('#buildingId').val();
    var staffIds = $('#staffList').find('tbody input[type="checkbox"]:checked').map(function(){
        return $(this).val();
    }).get();
    data['staffIds'] = staffIds;

    console.log("Data to send:", data); // Debug log

    if(data['staffIds'].length > 0) {
        assignment(data);
    } else {
        alert("Vui lòng chọn ít nhất một nhân viên!");
    }
});
               function assignment(data){
    console.log("Calling assignment function with data:", data); // Debug log

    $.ajax({
        type: 'POST',
        url: "${BuildingAPI}/assignment",
        data: JSON.stringify(data),
        contentType: 'application/json',
        success: function(response){
            console.log("Assignment successful", response);
            $('#assignmentBuildingModal').modal('hide');
            alert("Giao tòa nhà thành công!");
        },
        error: function(xhr, status, error){
        console.log("=== DEBUG INFO ===");
        console.log("Error:", error);
        console.log("Status:", status);
        console.log("Status Code:", xhr.status);
        console.log("Status Text:", xhr.statusText);
        console.log("Response Text:", xhr.responseText);
        console.log("Response JSON:", xhr.responseJSON);
        console.log("=== END DEBUG ===");

        let errorMsg = "Có lỗi xảy ra khi giao tòa nhà!";
        if (xhr.responseJSON && xhr.responseJSON.message) {
            errorMsg += "\nChi tiết: " + xhr.responseJSON.message;
        }
        alert(errorMsg);
    }
    });
}
                 $('#btnSearchBuilding').click(function (e){
                   e.preventDefault();
                   $('#listForm').submit();
            });
                 function deleteBuilding(id){
                 var buildingId = [id];
                 deleteBuildings(buildingId);
                 }
                 $('#btnDeleteBuilding').click(function(e){
				e.preventDefault();
				var buildingIds = $('#tableList').find('tbody input[type="checkbox"]:checked').map(function(){
					return $(this).val();
				}).get();
                deleteBuildings(buildingIds);
			});
                 function deleteBuildings(data){
                     $.ajax({
            type: 'Delete',
            url: "${BuildingAPI}/" + data,
            data: JSON.stringify(data),
            contentType: 'application/json',
            success: function(respond){
                 window.location.href = "<c:url value="/admin/building-list?message=delete_success"/>";
            },
            error: function(respond){
                console.log("Fail");
                console.log(respond);
            }
        });
                 }
</script>
</body>
</html>
