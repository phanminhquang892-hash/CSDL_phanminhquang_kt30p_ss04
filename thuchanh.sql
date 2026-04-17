
create table task (
    task_id int primary key,
    task_name varchar(50) not null,
    details text,
    status tinyint(1)
);

-- thêm dữ liệu
insert into task (task_id, task_name, details, status)
values 
(9, 'làm bài tập elearning', 'làm bài tập session02 - môn cơ sở dữ liệu', 1),
(10, 'học sql cơ bản', 'xem video hướng dẫn về lệnh insert và update', 0);

-- cập nhật dữ liệu
update task
set status = 1
where task_id = 10;

-- xóa dữ liệu
delete from task
where task_id = 9;

-- lấy dữ liệu tất cả
select * 
from task;

-- lấy dữ liệu theo í
select task_name, status
from task;