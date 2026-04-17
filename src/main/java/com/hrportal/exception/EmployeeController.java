@GetMapping("/employees/{code}")
public String detail(@PathVariable String code, HttpSession session, Model model) {
    if (session.getAttribute("loggedUser") == null) return "redirect:/login";

    Employee emp = employeeService.getByCode(code);
    if (emp == null) throw new RuntimeException("Nhân viên [" + code + "] không tồn tại!");

    if (!"hr_manager".equals(session.getAttribute("role_key"))) {
        model.addAttribute("displaySalary", "***");
    } else {
        model.addAttribute("displaySalary", emp.getSalary());
    }
    
    model.addAttribute("employee", emp);
    return "employees/detail";
}