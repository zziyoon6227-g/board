<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>

    <style>
        body {
            font-family: "Malgun Gothic", Arial, sans-serif;
            margin: 40px;
            background-color: #ffffff;
            color: #000000;
            line-height: 1.4;
        }

        h2 {
            border-bottom: 2px solid #000000;
            padding-bottom: 10px;
        }

        .write-section,
        .detail-section {
            margin: 20px 0;
            padding: 15px;
            border: 1px solid #000000;
            width: 650px;
        }

        .form-group {
            margin-bottom: 10px;
        }

        .form-group label {
            display: inline-block;
            width: 60px;
            font-weight: bold;
        }

        input[type="text"],
        textarea {
            padding: 6px;
            border: 1px solid #000000;
            font-size: 14px;
            box-sizing: border-box;
        }

        input[type="text"] {
            width: 550px;
        }

        textarea {
            width: 550px;
            height: 80px;
            vertical-align: top;
        }

        button,
        .btn-link {
            padding: 8px 20px;
            background-color: #000000;
            color: #ffffff;
            border: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
        }

        button:hover,
        .btn-link:hover {
            background-color: #333333;
        }

        table {
            border-collapse: collapse;
            width: 750px;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #000000;
            padding: 10px;
            text-align: left;
            font-size: 14px;
        }

        th {
            background-color: #f2f2f2;
            font-weight: bold;
            text-align: center;
        }

        .text-center {
            text-align: center;
        }

        .title-link {
            color: #000000;
            text-decoration: none;
            font-weight: bold;
        }

        .title-link:hover {
            text-decoration: underline;
        }

        .btn-small {
            padding: 4px 8px;
            background-color: #333333;
            color: #ffffff;
            font-size: 12px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .btn-delete:hover {
            background-color: #cc0000;
        }
    </style>
</head>
<body>

<h2>${pageTitle}</h2>

<c:choose>
    <c:when test="${not empty editBoard}">
        <div class="write-section">
            <h3>게시글 수정</h3>

            <form action="/board/update" method="post">
                <input type="hidden" name="bno" value="${editBoard.bno}">

                <div class="form-group">
                    <label for="title">제목</label>
                    <input type="text"
                           id="title"
                           name="title"
                           required
                           value="<c:out value='${editBoard.title}' />">
                </div>

                <div class="form-group">
                    <label for="writer">작성자</label>
                    <input type="text"
                           id="writer"
                           name="writer"
                           style="width: 200px;"
                           required
                           value="<c:out value='${editBoard.writer}' />">
                </div>

                <div class="form-group">
                    <label for="content">내용</label>
                    <textarea id="content"
                              name="content"
                              required><c:out value="${editBoard.content}" /></textarea>
                </div>

                <div style="text-align:right; width:610px;">
                    <button type="submit">수정 완료</button>
                    <a href="/board" class="btn-link">취소</a>
                </div>
            </form>
        </div>
    </c:when>

    <c:otherwise>
        <div class="write-section">
            <h3>새 게시글 작성</h3>

            <form action="/board/write" method="post">
                <div class="form-group">
                    <label for="title">제목</label>
                    <input type="text"
                           id="title"
                           name="title"
                           required
                           placeholder="제목을 입력하세요">
                </div>

                <div class="form-group">
                    <label for="writer">작성자</label>
                    <input type="text"
                           id="writer"
                           name="writer"
                           style="width: 200px;"
                           required
                           placeholder="작성자">
                </div>

                <div class="form-group">
                    <label for="content">내용</label>
                    <textarea id="content"
                              name="content"
                              required
                              placeholder="내용을 입력하세요"></textarea>
                </div>

                <div style="text-align:right; width:610px;">
                    <button type="submit">게시글 등록</button>
                </div>
            </form>
        </div>
    </c:otherwise>
</c:choose>

<c:if test="${not empty boardDetail}">
    <div class="detail-section">
        <h3>게시글 상세조회</h3>

        <p><strong>번호:</strong> ${boardDetail.bno}</p>
        <p><strong>제목:</strong> <c:out value="${boardDetail.title}" /></p>
        <p><strong>작성자:</strong> <c:out value="${boardDetail.writer}" /></p>
        <p><strong>작성일:</strong> ${boardDetail.regdate.toLocalDate()} ${boardDetail.regdate.toLocalTime().withNano(0)}</p>
        <p><strong>내용:</strong></p>
        <div style="border:1px solid #000; padding:10px; min-height:60px;">
            <c:out value="${boardDetail.content}" />
        </div>

        <br>
        <a href="/board/edit?bno=${boardDetail.bno}" class="btn-link">수정</a>
        <a href="/board" class="btn-link">목록으로</a>
    </div>
</c:if>

<h3>등록된 게시글 목록</h3>

<table>
    <thead>
        <tr>
            <th style="width:10%;">번호</th>
            <th style="width:45%;">제목 / 내용</th>
            <th style="width:15%;">작성자</th>
            <th style="width:15%;">작성일시</th>
            <th style="width:15%;">관리</th>
        </tr>
    </thead>

    <tbody>
    <c:choose>
        <c:when test="${empty boardList}">
            <tr>
                <td colspan="5" class="text-center">
                    등록된 게시글이 존재하지 않습니다.
                </td>
            </tr>
        </c:when>

        <c:otherwise>
            <c:forEach var="board" items="${boardList}">
                <tr>
                    <td class="text-center">${board.bno}</td>

                    <td>
                        <a href="/board/detail?bno=${board.bno}" class="title-link">
                            <c:out value="${board.title}" />
                        </a>

                        <br>

                        <span style="color:#555555; font-size:13px;">
                            <c:out value="${board.content}" />
                        </span>
                    </td>

                    <td class="text-center">
                        <c:out value="${board.writer}" />
                    </td>

                    <td class="text-center" style="font-size:12px;">
                        ${board.regdate.toLocalDate()}
                        ${board.regdate.toLocalTime().withNano(0)}
                    </td>

                    <td class="text-center">
                        <a href="/board/edit?bno=${board.bno}" class="btn-small">수정</a>

                        <form action="/board/delete" method="post" style="margin:5px 0 0 0;">
                            <input type="hidden" name="bno" value="${board.bno}">

                            <button type="submit"
                                    class="btn-small btn-delete"
                                    onclick="return confirm('정말 삭제하시겠습니까?');">
                                삭제
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </c:otherwise>
    </c:choose>
    </tbody>
</table>

</body>
</html>