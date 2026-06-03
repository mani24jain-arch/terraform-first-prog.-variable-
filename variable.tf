variable "singlee_rg" {
  type = string
}
variable "twoo_rg" {
  type = list(string)

}
variable "mapp_rg" {
  type = map(string)

}
variable "nested_rg" {
  type = map(any)

}