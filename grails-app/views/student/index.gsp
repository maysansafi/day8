<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <g:set var="entityName" value="${message(code: 'student.label', default: 'Student')}" />
    <title><g:message code="default.list.label" args="[entityName]" /></title>
</head>

<body>

<div id="content" role="main">

    <div class="container">

        <section class="row">

            <a href="#list-student" 
               class="visually-hidden-focusable" 
               tabindex="-1">
                <g:message code="default.link.skip.label" 
                           default="Skip to content&hellip;"/>
            </a>


            <nav class="navbar navbar-expand-lg bg-body-tertiary">

                <ul class="navbar-nav container-fluid">

                    <li class="nav-item">
                        <a class="nav-link btn" 
                           aria-label="Home" 
                           href="${createLink(uri: '/')}">

                            <i class="bi-house"></i>
                            <g:message code="default.home.label"/>

                        </a>
                    </li>


                    <li class="nav-item me-lg-auto">

                        <g:link class="nav-link btn" 
                                aria-label="List" 
                                action="create">

                            <i class="bi-database-add"></i>

                            <g:message code="default.new.label" 
                                       args="[entityName]" />

                        </g:link>

                    </li>

                </ul>

            </nav>

        </section>



        <section class="row">


            <div id="list-student" 
                 class="col-12 content scaffold-list" 
                 role="main">


                <h1>
                    <g:message code="default.list.label" 
                               args="[entityName]" />
                </h1>



                <!-- Search -->

                <g:form action="index" method="GET">


                    <input type="text"
                           name="search"
                           value="${search ?: ''}"
                           placeholder="Search by name">


                    <button type="submit">
                        Search
                    </button>


                </g:form>



                <br>



                <g:if test="${flash.message}">

                    <div class="alert alert-primary" role="alert">

                        <i class="bi-info-circle"></i>

                        ${flash.message}

                    </div>

                </g:if>




                <!-- Student Table -->


                <table class="table table-striped table-sm">


                    <thead>

                        <tr>

                            <th>Name</th>

                            <th>Email</th>

                            <th>Actions</th>

                        </tr>

                    </thead>



                    <tbody>


                    <g:each in="${studentList}" var="student">


                        <tr>


                            <td>
                                ${student.name}
                            </td>


                            <td>
                                ${student.email}
                            </td>



                            <td>


                                <g:link action="show" 
                                        id="${student.id}">

                                    Show

                                </g:link>


                                &nbsp;


                                <g:link action="edit" 
                                        id="${student.id}">

                                    Edit

                                </g:link>


                            </td>


                        </tr>


                    </g:each>


                    </tbody>


                </table>




                <!-- Pagination -->


                <g:if test="${studentCount > params.int('max')}">


                    <div class="btn-toolbar mb-3" 
                         role="toolbar">


                        <g:paginate 
                            activeClass="active"
                            class="btn"
                            total="${studentCount ?: 0}" />


                    </div>


                </g:if>



            </div>


        </section>


    </div>


</div>


</body>

</html>