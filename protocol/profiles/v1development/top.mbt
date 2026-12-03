///|
#derive(Eq)
pub(all) struct ProfilesDictionary {
  mut mapping_table : Array[Mapping]
  mut location_table : Array[Location]
  mut function_table : Array[Function]
  mut link_table : Array[Link]
  mut string_table : Array[String]
  mut attribute_table : Array[KeyValueAndUnit]
  mut stack_table : Array[Stack]
}

///|
pub impl @protobuf.Sized for ProfilesDictionary with fn size_of(self) {
  let mut size = 0U
  for s in self.mapping_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.location_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.function_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.link_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.string_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.attribute_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  for s in self.stack_table {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size
}

///|
pub impl Default for ProfilesDictionary with fn default() -> ProfilesDictionary {
  {
    mapping_table: [],
    location_table: [],
    function_table: [],
    link_table: [],
    string_table: [],
    attribute_table: [],
    stack_table: [],
  }
}

///|
pub fn ProfilesDictionary::new(
  mapping_table : Array[Mapping],
  location_table : Array[Location],
  function_table : Array[Function],
  link_table : Array[Link],
  string_table : Array[String],
  attribute_table : Array[KeyValueAndUnit],
  stack_table : Array[Stack],
) -> ProfilesDictionary {
  {
    mapping_table,
    location_table,
    function_table,
    link_table,
    string_table,
    attribute_table,
    stack_table,
  }
}

///|
pub impl @protobuf.Read for ProfilesDictionary with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> ProfilesDictionary raise {
  let msg : ProfilesDictionary = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.mapping_table.push((reader |> @protobuf.read_message() : Mapping))
        (2, _) =>
          msg.location_table.push(
            (reader |> @protobuf.read_message() : Location),
          )
        (3, _) =>
          msg.function_table.push(
            (reader |> @protobuf.read_message() : Function),
          )
        (4, _) =>
          msg.link_table.push((reader |> @protobuf.read_message() : Link))
        (5, _) => msg.string_table.push(reader |> @protobuf.read_string())
        (6, _) =>
          msg.attribute_table.push(
            (reader |> @protobuf.read_message() : KeyValueAndUnit),
          )
        (7, _) =>
          msg.stack_table.push((reader |> @protobuf.read_message() : Stack))
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for ProfilesDictionary with fn write(
  self : ProfilesDictionary,
  writer : &@protobuf.Writer,
) -> Unit raise {
  for item in self.mapping_table {
    writer |> @protobuf.write_varint(10UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  for item in self.location_table {
    writer |> @protobuf.write_varint(18UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  for item in self.function_table {
    writer |> @protobuf.write_varint(26UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  for item in self.link_table {
    writer |> @protobuf.write_varint(34UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  for item in self.string_table {
    writer |> @protobuf.write_varint(42UL)
    writer |> @protobuf.write_string(item)
  }
  for item in self.attribute_table {
    writer |> @protobuf.write_varint(50UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  for item in self.stack_table {
    writer |> @protobuf.write_varint(58UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
}

///|
pub impl ToJson for ProfilesDictionary with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.mapping_table != Default::default() {
    json["mappingTable"] = Json(self.mapping_table)
  }
  if self.location_table != Default::default() {
    json["locationTable"] = Json(self.location_table)
  }
  if self.function_table != Default::default() {
    json["functionTable"] = Json(self.function_table)
  }
  if self.link_table != Default::default() {
    json["linkTable"] = Json(self.link_table)
  }
  if self.string_table != Default::default() {
    json["stringTable"] = Json(self.string_table)
  }
  if self.attribute_table != Default::default() {
    json["attributeTable"] = Json(self.attribute_table)
  }
  if self.stack_table != Default::default() {
    json["stackTable"] = Json(self.stack_table)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for ProfilesDictionary with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> ProfilesDictionary raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for ProfilesDictionary"))
  }
  let message : ProfilesDictionary = Default::default()
  for key, value in obj {
    match (key, value) {
      ("mappingTable", Array(value)) =>
        message.mapping_table = value.map(v => @json.from_json(v, path~))
      ("locationTable", Array(value)) =>
        message.location_table = value.map(v => @json.from_json(v, path~))
      ("functionTable", Array(value)) =>
        message.function_table = value.map(v => @json.from_json(v, path~))
      ("linkTable", Array(value)) =>
        message.link_table = value.map(v => @json.from_json(v, path~))
      ("stringTable", Array(value)) =>
        message.string_table = value.map(v => @json.from_json(v, path~))
      ("attributeTable", Array(value)) =>
        message.attribute_table = value.map(v => @json.from_json(v, path~))
      ("stackTable", Array(value)) =>
        message.stack_table = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for ProfilesDictionary with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> ProfilesDictionary raise {
  let msg : ProfilesDictionary = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.mapping_table.push(
            (reader |> @protobuf.async_read_message() : Mapping),
          )
        (2, _) =>
          msg.location_table.push(
            (reader |> @protobuf.async_read_message() : Location),
          )
        (3, _) =>
          msg.function_table.push(
            (reader |> @protobuf.async_read_message() : Function),
          )
        (4, _) =>
          msg.link_table.push((reader |> @protobuf.async_read_message() : Link))
        (5, _) => msg.string_table.push(reader |> @protobuf.async_read_string())
        (6, _) =>
          msg.attribute_table.push(
            (reader |> @protobuf.async_read_message() : KeyValueAndUnit),
          )
        (7, _) =>
          msg.stack_table.push(
            (reader |> @protobuf.async_read_message() : Stack),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for ProfilesDictionary with fn write(
  self : ProfilesDictionary,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  for item in self.mapping_table {
    writer |> @protobuf.async_write_varint(10UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  for item in self.location_table {
    writer |> @protobuf.async_write_varint(18UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  for item in self.function_table {
    writer |> @protobuf.async_write_varint(26UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  for item in self.link_table {
    writer |> @protobuf.async_write_varint(34UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  for item in self.string_table {
    writer |> @protobuf.async_write_varint(42UL)
    writer |> @protobuf.async_write_string(item)
  }
  for item in self.attribute_table {
    writer |> @protobuf.async_write_varint(50UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  for item in self.stack_table {
    writer |> @protobuf.async_write_varint(58UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
}

///|
#derive(Eq)
pub(all) struct ProfilesData {
  mut resource_profiles : Array[ResourceProfiles]
  mut dictionary : ProfilesDictionary
}

///|
pub impl @protobuf.Sized for ProfilesData with fn size_of(self) {
  let mut size = 0U
  for s in self.resource_profiles {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size += 1U +
    ({
      let size = @protobuf.size_of(self.dictionary)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for ProfilesData with fn default() -> ProfilesData {
  { resource_profiles: [], dictionary: Default::default(), }
}

///|
pub fn ProfilesData::new(
  resource_profiles : Array[ResourceProfiles],
  dictionary : ProfilesDictionary,
) -> ProfilesData {
  { resource_profiles, dictionary, }
}

///|
pub impl @protobuf.Read for ProfilesData with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> ProfilesData raise {
  let msg : ProfilesData = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.resource_profiles.push(
            (reader |> @protobuf.read_message() : ResourceProfiles),
          )
        (2, _) =>
          msg.dictionary = (
            reader |> @protobuf.read_message() : ProfilesDictionary)
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for ProfilesData with fn write(
  self : ProfilesData,
  writer : &@protobuf.Writer,
) -> Unit raise {
  for item in self.resource_profiles {
    writer |> @protobuf.write_varint(10UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  writer |> @protobuf.write_varint(18UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.dictionary))
  @protobuf.Write::write(self.dictionary, writer)
}

///|
pub impl ToJson for ProfilesData with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.resource_profiles != Default::default() {
    json["resourceProfiles"] = Json(self.resource_profiles)
  }
  if self.dictionary != Default::default() {
    json["dictionary"] = ToJson::to_json(self.dictionary)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for ProfilesData with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> ProfilesData raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for ProfilesData"))
  }
  let message : ProfilesData = Default::default()
  for key, value in obj {
    match (key, value) {
      ("resourceProfiles", Array(value)) =>
        message.resource_profiles = value.map(v => @json.from_json(v, path~))
      ("dictionary", value) =>
        message.dictionary = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for ProfilesData with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> ProfilesData raise {
  let msg : ProfilesData = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.resource_profiles.push(
            (reader |> @protobuf.async_read_message() : ResourceProfiles),
          )
        (2, _) =>
          msg.dictionary = (
            reader |> @protobuf.async_read_message() : ProfilesDictionary)
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for ProfilesData with fn write(
  self : ProfilesData,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  for item in self.resource_profiles {
    writer |> @protobuf.async_write_varint(10UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  writer |> @protobuf.async_write_varint(18UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.dictionary))
  @protobuf.AsyncWrite::write(self.dictionary, writer)
}

///|
#derive(Eq)
pub(all) struct ResourceProfiles {
  mut resource : @v11.Resource
  mut scope_profiles : Array[ScopeProfiles]
  mut schema_url : String
}

///|
pub impl @protobuf.Sized for ResourceProfiles with fn size_of(self) {
  let mut size = 0U
  size += 1U +
    ({
      let size = @protobuf.size_of(self.resource)
      @protobuf.size_of(size) + size
    })
  for s in self.scope_profiles {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size += 1U +
    ({
      let size = @protobuf.size_of(self.schema_url)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for ResourceProfiles with fn default() -> ResourceProfiles {
  {
    resource: @v11.Resource::default(),
    scope_profiles: [],
    schema_url: Default::default(),
  }
}

///|
pub fn ResourceProfiles::new(
  resource : @v11.Resource,
  scope_profiles : Array[ScopeProfiles],
  schema_url : String,
) -> ResourceProfiles {
  { resource, scope_profiles, schema_url, }
}

///|
pub impl @protobuf.Read for ResourceProfiles with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> ResourceProfiles raise {
  let msg : ResourceProfiles = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.resource = (reader |> @protobuf.read_message() : @v11.Resource)
        (2, _) =>
          msg.scope_profiles.push(
            (reader |> @protobuf.read_message() : ScopeProfiles),
          )
        (3, _) => msg.schema_url = reader |> @protobuf.read_string()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for ResourceProfiles with fn write(
  self : ResourceProfiles,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(10UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.resource))
  @protobuf.Write::write(self.resource, writer)
  for item in self.scope_profiles {
    writer |> @protobuf.write_varint(18UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  writer |> @protobuf.write_varint(26UL)
  writer |> @protobuf.write_string(self.schema_url)
}

///|
pub impl ToJson for ResourceProfiles with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.resource != Default::default() {
    json["resource"] = Json(self.resource)
  }
  if self.scope_profiles != Default::default() {
    json["scopeProfiles"] = Json(self.scope_profiles)
  }
  if self.schema_url != Default::default() {
    json["schemaUrl"] = Json(self.schema_url)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for ResourceProfiles with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> ResourceProfiles raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for ResourceProfiles"))
  }
  let message : ResourceProfiles = Default::default()
  for key, value in obj {
    match (key, value) {
      ("resource", value) => message.resource = @json.from_json(value, path~)
      ("scopeProfiles", Array(value)) =>
        message.scope_profiles = value.map(v => @json.from_json(v, path~))
      ("schemaUrl", value) => message.schema_url = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for ResourceProfiles with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> ResourceProfiles raise {
  let msg : ResourceProfiles = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.resource = (
            reader |> @protobuf.async_read_message() : @v11.Resource)
        (2, _) =>
          msg.scope_profiles.push(
            (reader |> @protobuf.async_read_message() : ScopeProfiles),
          )
        (3, _) => msg.schema_url = reader |> @protobuf.async_read_string()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for ResourceProfiles with fn write(
  self : ResourceProfiles,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(10UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.resource))
  @protobuf.AsyncWrite::write(self.resource, writer)
  for item in self.scope_profiles {
    writer |> @protobuf.async_write_varint(18UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  writer |> @protobuf.async_write_varint(26UL)
  writer |> @protobuf.async_write_string(self.schema_url)
}

///|
#derive(Eq)
pub(all) struct ScopeProfiles {
  mut scope : @v1.InstrumentationScope
  mut profiles : Array[Profile]
  mut schema_url : String
}

///|
pub impl @protobuf.Sized for ScopeProfiles with fn size_of(self) {
  let mut size = 0U
  size += 1U +
    ({
      let size = @protobuf.size_of(self.scope)
      @protobuf.size_of(size) + size
    })
  for s in self.profiles {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size += 1U +
    ({
      let size = @protobuf.size_of(self.schema_url)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for ScopeProfiles with fn default() -> ScopeProfiles {
  {
    scope: @v1.InstrumentationScope::default(),
    profiles: [],
    schema_url: Default::default(),
  }
}

///|
pub fn ScopeProfiles::new(
  scope : @v1.InstrumentationScope,
  profiles : Array[Profile],
  schema_url : String,
) -> ScopeProfiles {
  { scope, profiles, schema_url, }
}

///|
pub impl @protobuf.Read for ScopeProfiles with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> ScopeProfiles raise {
  let msg : ScopeProfiles = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.scope = (
            reader |> @protobuf.read_message() : @v1.InstrumentationScope)
        (2, _) =>
          msg.profiles.push((reader |> @protobuf.read_message() : Profile))
        (3, _) => msg.schema_url = reader |> @protobuf.read_string()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for ScopeProfiles with fn write(
  self : ScopeProfiles,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(10UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.scope))
  @protobuf.Write::write(self.scope, writer)
  for item in self.profiles {
    writer |> @protobuf.write_varint(18UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  writer |> @protobuf.write_varint(26UL)
  writer |> @protobuf.write_string(self.schema_url)
}

///|
pub impl ToJson for ScopeProfiles with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.scope != Default::default() {
    json["scope"] = Json(self.scope)
  }
  if self.profiles != Default::default() {
    json["profiles"] = Json(self.profiles)
  }
  if self.schema_url != Default::default() {
    json["schemaUrl"] = Json(self.schema_url)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for ScopeProfiles with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> ScopeProfiles raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for ScopeProfiles"))
  }
  let message : ScopeProfiles = Default::default()
  for key, value in obj {
    match (key, value) {
      ("scope", value) => message.scope = @json.from_json(value, path~)
      ("profiles", Array(value)) =>
        message.profiles = value.map(v => @json.from_json(v, path~))
      ("schemaUrl", value) => message.schema_url = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for ScopeProfiles with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> ScopeProfiles raise {
  let msg : ScopeProfiles = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.scope = (
            reader |> @protobuf.async_read_message() : @v1.InstrumentationScope)
        (2, _) =>
          msg.profiles.push(
            (reader |> @protobuf.async_read_message() : Profile),
          )
        (3, _) => msg.schema_url = reader |> @protobuf.async_read_string()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for ScopeProfiles with fn write(
  self : ScopeProfiles,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(10UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.scope))
  @protobuf.AsyncWrite::write(self.scope, writer)
  for item in self.profiles {
    writer |> @protobuf.async_write_varint(18UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  writer |> @protobuf.async_write_varint(26UL)
  writer |> @protobuf.async_write_string(self.schema_url)
}

///|
#derive(Eq)
pub(all) struct Profile {
  mut sample_type : ValueType
  mut samples : Array[Sample]
  mut time_unix_nano : UInt64
  mut duration_nano : UInt64
  mut period_type : ValueType
  mut period : Int64
  mut profile_id : Bytes
  mut dropped_attributes_count : UInt32
  mut original_payload_format : String
  mut original_payload : Bytes
  mut attribute_indices : Array[Int32]
}

///|
pub impl @protobuf.Sized for Profile with fn size_of(self) {
  let mut size = 0U
  size += 1U +
    ({
      let size = @protobuf.size_of(self.sample_type)
      @protobuf.size_of(size) + size
    })
  for s in self.samples {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size += 1U + 8U
  size += 1U + @protobuf.size_of(self.duration_nano)
  size += 1U +
    ({
      let size = @protobuf.size_of(self.period_type)
      @protobuf.size_of(size) + size
    })
  size += 1U + @protobuf.size_of(self.period)
  size += 1U +
    ({
      let size = @protobuf.size_of(self.profile_id)
      @protobuf.size_of(size) + size
    })
  size += 1U + @protobuf.size_of(self.dropped_attributes_count)
  size += 1U +
    ({
      let size = @protobuf.size_of(self.original_payload_format)
      @protobuf.size_of(size) + size
    })
  size += 1U +
    ({
      let size = @protobuf.size_of(self.original_payload)
      @protobuf.size_of(size) + size
    })
  size += 1U +
    ({
      let size = self.attribute_indices
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Profile with fn default() -> Profile {
  {
    sample_type: Default::default(),
    samples: [],
    time_unix_nano: Default::default(),
    duration_nano: Default::default(),
    period_type: Default::default(),
    period: Default::default(),
    profile_id: Default::default(),
    dropped_attributes_count: Default::default(),
    original_payload_format: Default::default(),
    original_payload: Default::default(),
    attribute_indices: [],
  }
}

///|
pub fn Profile::new(
  sample_type : ValueType,
  samples : Array[Sample],
  time_unix_nano : UInt64,
  duration_nano : UInt64,
  period_type : ValueType,
  period : Int64,
  profile_id : Bytes,
  dropped_attributes_count : UInt32,
  original_payload_format : String,
  original_payload : Bytes,
  attribute_indices : Array[Int32],
) -> Profile {
  {
    sample_type,
    samples,
    time_unix_nano,
    duration_nano,
    period_type,
    period,
    profile_id,
    dropped_attributes_count,
    original_payload_format,
    original_payload,
    attribute_indices,
  }
}

///|
pub impl @protobuf.Read for Profile with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Profile raise {
  let msg : Profile = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.sample_type = (reader |> @protobuf.read_message() : ValueType)
        (2, _) =>
          msg.samples.push((reader |> @protobuf.read_message() : Sample))
        (3, _) => msg.time_unix_nano = reader |> @protobuf.read_fixed64()
        (4, _) => msg.duration_nano = reader |> @protobuf.read_uint64()
        (5, _) =>
          msg.period_type = (reader |> @protobuf.read_message() : ValueType)
        (6, _) => msg.period = reader |> @protobuf.read_int64()
        (7, _) => msg.profile_id = reader |> @protobuf.read_bytes()
        (8, _) =>
          msg.dropped_attributes_count = reader |> @protobuf.read_uint32()
        (9, _) =>
          msg.original_payload_format = reader |> @protobuf.read_string()
        (10, _) => msg.original_payload = reader |> @protobuf.read_bytes()
        (11, _) =>
          msg.attribute_indices.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Profile with fn write(
  self : Profile,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(10UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.sample_type))
  @protobuf.Write::write(self.sample_type, writer)
  for item in self.samples {
    writer |> @protobuf.write_varint(18UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  writer |> @protobuf.write_varint(25UL)
  writer |> @protobuf.write_fixed64(self.time_unix_nano)
  writer |> @protobuf.write_varint(32UL)
  writer |> @protobuf.write_uint64(self.duration_nano)
  writer |> @protobuf.write_varint(42UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.period_type))
  @protobuf.Write::write(self.period_type, writer)
  writer |> @protobuf.write_varint(48UL)
  writer |> @protobuf.write_int64(self.period)
  writer |> @protobuf.write_varint(58UL)
  writer |> @protobuf.write_bytes(self.profile_id)
  writer |> @protobuf.write_varint(64UL)
  writer |> @protobuf.write_uint32(self.dropped_attributes_count)
  writer |> @protobuf.write_varint(74UL)
  writer |> @protobuf.write_string(self.original_payload_format)
  writer |> @protobuf.write_varint(82UL)
  writer |> @protobuf.write_bytes(self.original_payload)
  writer |> @protobuf.write_varint(90UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.write_int32(item)
  }
}

///|
pub impl ToJson for Profile with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.sample_type != Default::default() {
    json["sampleType"] = ToJson::to_json(self.sample_type)
  }
  if self.samples != Default::default() {
    json["samples"] = Json(self.samples)
  }
  if self.time_unix_nano != Default::default() {
    json["timeUnixNano"] = Json(self.time_unix_nano)
  }
  if self.duration_nano != Default::default() {
    json["durationNano"] = Json(self.duration_nano)
  }
  if self.period_type != Default::default() {
    json["periodType"] = ToJson::to_json(self.period_type)
  }
  if self.period != Default::default() {
    json["period"] = Json(self.period)
  }
  if self.profile_id != Default::default() {
    json["profileId"] = Json(@protobuf.base64_encode(self.profile_id))
  }
  if self.dropped_attributes_count != Default::default() {
    json["droppedAttributesCount"] = Json(self.dropped_attributes_count)
  }
  if self.original_payload_format != Default::default() {
    json["originalPayloadFormat"] = Json(self.original_payload_format)
  }
  if self.original_payload != Default::default() {
    json["originalPayload"] = Json(
      @protobuf.base64_encode(self.original_payload),
    )
  }
  if self.attribute_indices != Default::default() {
    json["attributeIndices"] = Json(self.attribute_indices)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Profile with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Profile raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Profile"))
  }
  let message : Profile = Default::default()
  for key, value in obj {
    match (key, value) {
      ("sampleType", value) =>
        message.sample_type = @json.from_json(value, path~)
      ("samples", Array(value)) =>
        message.samples = value.map(v => @json.from_json(v, path~))
      ("timeUnixNano", value) =>
        message.time_unix_nano = @json.from_json(value, path~)
      ("durationNano", value) =>
        message.duration_nano = @json.from_json(value, path~)
      ("periodType", value) =>
        message.period_type = @json.from_json(value, path~)
      ("period", value) => message.period = @json.from_json(value, path~)
      ("profileId", String(value)) =>
        message.profile_id = @protobuf.base64_decode(value) catch {
          _ => raise JsonDecodeError((path.add_key(key), "Invalid base64"))
        }
      ("droppedAttributesCount", value) =>
        message.dropped_attributes_count = @json.from_json(value, path~)
      ("originalPayloadFormat", value) =>
        message.original_payload_format = @json.from_json(value, path~)
      ("originalPayload", String(value)) =>
        message.original_payload = @protobuf.base64_decode(value) catch {
          _ => raise JsonDecodeError((path.add_key(key), "Invalid base64"))
        }
      ("attributeIndices", Array(value)) =>
        message.attribute_indices = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Profile with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Profile raise {
  let msg : Profile = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.sample_type = (
            reader |> @protobuf.async_read_message() : ValueType)
        (2, _) =>
          msg.samples.push((reader |> @protobuf.async_read_message() : Sample))
        (3, _) => msg.time_unix_nano = reader |> @protobuf.async_read_fixed64()
        (4, _) => msg.duration_nano = reader |> @protobuf.async_read_uint64()
        (5, _) =>
          msg.period_type = (
            reader |> @protobuf.async_read_message() : ValueType)
        (6, _) => msg.period = reader |> @protobuf.async_read_int64()
        (7, _) => msg.profile_id = reader |> @protobuf.async_read_bytes()
        (8, _) =>
          msg.dropped_attributes_count = reader |> @protobuf.async_read_uint32()
        (9, _) =>
          msg.original_payload_format = reader |> @protobuf.async_read_string()
        (10, _) => msg.original_payload = reader |> @protobuf.async_read_bytes()
        (11, _) =>
          msg.attribute_indices.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Profile with fn write(
  self : Profile,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(10UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.sample_type))
  @protobuf.AsyncWrite::write(self.sample_type, writer)
  for item in self.samples {
    writer |> @protobuf.async_write_varint(18UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  writer |> @protobuf.async_write_varint(25UL)
  writer |> @protobuf.async_write_fixed64(self.time_unix_nano)
  writer |> @protobuf.async_write_varint(32UL)
  writer |> @protobuf.async_write_uint64(self.duration_nano)
  writer |> @protobuf.async_write_varint(42UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.period_type))
  @protobuf.AsyncWrite::write(self.period_type, writer)
  writer |> @protobuf.async_write_varint(48UL)
  writer |> @protobuf.async_write_int64(self.period)
  writer |> @protobuf.async_write_varint(58UL)
  writer |> @protobuf.async_write_bytes(self.profile_id)
  writer |> @protobuf.async_write_varint(64UL)
  writer |> @protobuf.async_write_uint32(self.dropped_attributes_count)
  writer |> @protobuf.async_write_varint(74UL)
  writer |> @protobuf.async_write_string(self.original_payload_format)
  writer |> @protobuf.async_write_varint(82UL)
  writer |> @protobuf.async_write_bytes(self.original_payload)
  writer |> @protobuf.async_write_varint(90UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.async_write_int32(item)
  }
}

///|
#derive(Eq)
pub(all) struct Link {
  mut trace_id : Bytes
  mut span_id : Bytes
}

///|
pub impl @protobuf.Sized for Link with fn size_of(self) {
  let mut size = 0U
  size += 1U +
    ({
      let size = @protobuf.size_of(self.trace_id)
      @protobuf.size_of(size) + size
    })
  size += 1U +
    ({
      let size = @protobuf.size_of(self.span_id)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Link with fn default() -> Link {
  { trace_id: Default::default(), span_id: Default::default(), }
}

///|
pub fn Link::new(trace_id : Bytes, span_id : Bytes) -> Link {
  { trace_id, span_id, }
}

///|
pub impl @protobuf.Read for Link with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Link raise {
  let msg : Link = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.trace_id = reader |> @protobuf.read_bytes()
        (2, _) => msg.span_id = reader |> @protobuf.read_bytes()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Link with fn write(
  self : Link,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(10UL)
  writer |> @protobuf.write_bytes(self.trace_id)
  writer |> @protobuf.write_varint(18UL)
  writer |> @protobuf.write_bytes(self.span_id)
}

///|
pub impl ToJson for Link with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.trace_id != Default::default() {
    json["traceId"] = Json(@protobuf.base64_encode(self.trace_id))
  }
  if self.span_id != Default::default() {
    json["spanId"] = Json(@protobuf.base64_encode(self.span_id))
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Link with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Link raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Link"))
  }
  let message : Link = Default::default()
  for key, value in obj {
    match (key, value) {
      ("traceId", String(value)) =>
        message.trace_id = @protobuf.base64_decode(value) catch {
          _ => raise JsonDecodeError((path.add_key(key), "Invalid base64"))
        }
      ("spanId", String(value)) =>
        message.span_id = @protobuf.base64_decode(value) catch {
          _ => raise JsonDecodeError((path.add_key(key), "Invalid base64"))
        }
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Link with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Link raise {
  let msg : Link = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.trace_id = reader |> @protobuf.async_read_bytes()
        (2, _) => msg.span_id = reader |> @protobuf.async_read_bytes()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Link with fn write(
  self : Link,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(10UL)
  writer |> @protobuf.async_write_bytes(self.trace_id)
  writer |> @protobuf.async_write_varint(18UL)
  writer |> @protobuf.async_write_bytes(self.span_id)
}

///|
#derive(Eq)
pub(all) struct ValueType {
  mut type_strindex : Int32
  mut unit_strindex : Int32
}

///|
pub impl @protobuf.Sized for ValueType with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.type_strindex)
  size += 1U + @protobuf.size_of(self.unit_strindex)
  size
}

///|
pub impl Default for ValueType with fn default() -> ValueType {
  { type_strindex: Default::default(), unit_strindex: Default::default(), }
}

///|
pub fn ValueType::new(
  type_strindex : Int32,
  unit_strindex : Int32,
) -> ValueType {
  { type_strindex, unit_strindex, }
}

///|
pub impl @protobuf.Read for ValueType with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> ValueType raise {
  let msg : ValueType = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.type_strindex = reader |> @protobuf.read_int32()
        (2, _) => msg.unit_strindex = reader |> @protobuf.read_int32()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for ValueType with fn write(
  self : ValueType,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.type_strindex)
  writer |> @protobuf.write_varint(16UL)
  writer |> @protobuf.write_int32(self.unit_strindex)
}

///|
pub impl ToJson for ValueType with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.type_strindex != Default::default() {
    json["typeStrindex"] = Json(self.type_strindex)
  }
  if self.unit_strindex != Default::default() {
    json["unitStrindex"] = Json(self.unit_strindex)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for ValueType with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> ValueType raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for ValueType"))
  }
  let message : ValueType = Default::default()
  for key, value in obj {
    match (key, value) {
      ("typeStrindex", value) =>
        message.type_strindex = @json.from_json(value, path~)
      ("unitStrindex", value) =>
        message.unit_strindex = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for ValueType with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> ValueType raise {
  let msg : ValueType = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.type_strindex = reader |> @protobuf.async_read_int32()
        (2, _) => msg.unit_strindex = reader |> @protobuf.async_read_int32()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for ValueType with fn write(
  self : ValueType,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.type_strindex)
  writer |> @protobuf.async_write_varint(16UL)
  writer |> @protobuf.async_write_int32(self.unit_strindex)
}

///|
#derive(Eq)
pub(all) struct Sample {
  mut stack_index : Int32
  mut attribute_indices : Array[Int32]
  mut link_index : Int32
  mut values : Array[Int64]
  mut timestamps_unix_nano : Array[UInt64]
}

///|
pub impl @protobuf.Sized for Sample with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.stack_index)
  size += 1U +
    ({
      let size = self.attribute_indices
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size += 1U + @protobuf.size_of(self.link_index)
  size += 1U +
    ({
      let size = self.values
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size += 1U +
    ({
      let size = self.timestamps_unix_nano.length().reinterpret_as_uint() * 8
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Sample with fn default() -> Sample {
  {
    stack_index: Default::default(),
    attribute_indices: [],
    link_index: Default::default(),
    values: [],
    timestamps_unix_nano: [],
  }
}

///|
pub fn Sample::new(
  stack_index : Int32,
  attribute_indices : Array[Int32],
  link_index : Int32,
  values : Array[Int64],
  timestamps_unix_nano : Array[UInt64],
) -> Sample {
  { stack_index, attribute_indices, link_index, values, timestamps_unix_nano, }
}

///|
pub impl @protobuf.Read for Sample with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Sample raise {
  let msg : Sample = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.stack_index = reader |> @protobuf.read_int32()
        (2, _) =>
          msg.attribute_indices.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int32, None)).iter(),
          )
        (3, _) => msg.link_index = reader |> @protobuf.read_int32()
        (4, _) =>
          msg.values.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int64, None)).iter(),
          )
        (5, _) =>
          msg.timestamps_unix_nano.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_fixed64, Some(8))).iter(),
          )
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Sample with fn write(
  self : Sample,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.stack_index)
  writer |> @protobuf.write_varint(18UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.write_int32(item)
  }
  writer |> @protobuf.write_varint(24UL)
  writer |> @protobuf.write_int32(self.link_index)
  writer |> @protobuf.write_varint(34UL)
  let size = self.values
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.values {
    writer |> @protobuf.write_int64(item)
  }
  writer |> @protobuf.write_varint(42UL)
  let size = self.timestamps_unix_nano.length().reinterpret_as_uint() * 8
  writer |> @protobuf.write_uint32(size)
  for item in self.timestamps_unix_nano {
    writer |> @protobuf.write_fixed64(item)
  }
}

///|
pub impl ToJson for Sample with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.stack_index != Default::default() {
    json["stackIndex"] = Json(self.stack_index)
  }
  if self.attribute_indices != Default::default() {
    json["attributeIndices"] = Json(self.attribute_indices)
  }
  if self.link_index != Default::default() {
    json["linkIndex"] = Json(self.link_index)
  }
  if self.values != Default::default() {
    json["values"] = Json(self.values)
  }
  if self.timestamps_unix_nano != Default::default() {
    json["timestampsUnixNano"] = Json(self.timestamps_unix_nano)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Sample with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Sample raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Sample"))
  }
  let message : Sample = Default::default()
  for key, value in obj {
    match (key, value) {
      ("stackIndex", value) =>
        message.stack_index = @json.from_json(value, path~)
      ("attributeIndices", Array(value)) =>
        message.attribute_indices = value.map(v => @json.from_json(v, path~))
      ("linkIndex", value) => message.link_index = @json.from_json(value, path~)
      ("values", Array(value)) =>
        message.values = value.map(v => @json.from_json(v, path~))
      ("timestampsUnixNano", Array(value)) =>
        message.timestamps_unix_nano = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Sample with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Sample raise {
  let msg : Sample = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.stack_index = reader |> @protobuf.async_read_int32()
        (2, _) =>
          msg.attribute_indices.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int32, None)).iter(),
          )
        (3, _) => msg.link_index = reader |> @protobuf.async_read_int32()
        (4, _) =>
          msg.values.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int64, None)).iter(),
          )
        (5, _) =>
          msg.timestamps_unix_nano.push_iter(
            (reader
            |> @protobuf.async_read_packed(
              @protobuf.async_read_fixed64,
              Some(8),
            )).iter(),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Sample with fn write(
  self : Sample,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.stack_index)
  writer |> @protobuf.async_write_varint(18UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.async_write_int32(item)
  }
  writer |> @protobuf.async_write_varint(24UL)
  writer |> @protobuf.async_write_int32(self.link_index)
  writer |> @protobuf.async_write_varint(34UL)
  let size = self.values
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.values {
    writer |> @protobuf.async_write_int64(item)
  }
  writer |> @protobuf.async_write_varint(42UL)
  let size = self.timestamps_unix_nano.length().reinterpret_as_uint() * 8
  writer |> @protobuf.async_write_uint32(size)
  for item in self.timestamps_unix_nano {
    writer |> @protobuf.async_write_fixed64(item)
  }
}

///|
#derive(Eq)
pub(all) struct Mapping {
  mut memory_start : UInt64
  mut memory_limit : UInt64
  mut file_offset : UInt64
  mut filename_strindex : Int32
  mut attribute_indices : Array[Int32]
}

///|
pub impl @protobuf.Sized for Mapping with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.memory_start)
  size += 1U + @protobuf.size_of(self.memory_limit)
  size += 1U + @protobuf.size_of(self.file_offset)
  size += 1U + @protobuf.size_of(self.filename_strindex)
  size += 1U +
    ({
      let size = self.attribute_indices
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Mapping with fn default() -> Mapping {
  {
    memory_start: Default::default(),
    memory_limit: Default::default(),
    file_offset: Default::default(),
    filename_strindex: Default::default(),
    attribute_indices: [],
  }
}

///|
pub fn Mapping::new(
  memory_start : UInt64,
  memory_limit : UInt64,
  file_offset : UInt64,
  filename_strindex : Int32,
  attribute_indices : Array[Int32],
) -> Mapping {
  {
    memory_start,
    memory_limit,
    file_offset,
    filename_strindex,
    attribute_indices,
  }
}

///|
pub impl @protobuf.Read for Mapping with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Mapping raise {
  let msg : Mapping = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.memory_start = reader |> @protobuf.read_uint64()
        (2, _) => msg.memory_limit = reader |> @protobuf.read_uint64()
        (3, _) => msg.file_offset = reader |> @protobuf.read_uint64()
        (4, _) => msg.filename_strindex = reader |> @protobuf.read_int32()
        (5, _) =>
          msg.attribute_indices.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Mapping with fn write(
  self : Mapping,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_uint64(self.memory_start)
  writer |> @protobuf.write_varint(16UL)
  writer |> @protobuf.write_uint64(self.memory_limit)
  writer |> @protobuf.write_varint(24UL)
  writer |> @protobuf.write_uint64(self.file_offset)
  writer |> @protobuf.write_varint(32UL)
  writer |> @protobuf.write_int32(self.filename_strindex)
  writer |> @protobuf.write_varint(42UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.write_int32(item)
  }
}

///|
pub impl ToJson for Mapping with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.memory_start != Default::default() {
    json["memoryStart"] = Json(self.memory_start)
  }
  if self.memory_limit != Default::default() {
    json["memoryLimit"] = Json(self.memory_limit)
  }
  if self.file_offset != Default::default() {
    json["fileOffset"] = Json(self.file_offset)
  }
  if self.filename_strindex != Default::default() {
    json["filenameStrindex"] = Json(self.filename_strindex)
  }
  if self.attribute_indices != Default::default() {
    json["attributeIndices"] = Json(self.attribute_indices)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Mapping with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Mapping raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Mapping"))
  }
  let message : Mapping = Default::default()
  for key, value in obj {
    match (key, value) {
      ("memoryStart", value) =>
        message.memory_start = @json.from_json(value, path~)
      ("memoryLimit", value) =>
        message.memory_limit = @json.from_json(value, path~)
      ("fileOffset", value) =>
        message.file_offset = @json.from_json(value, path~)
      ("filenameStrindex", value) =>
        message.filename_strindex = @json.from_json(value, path~)
      ("attributeIndices", Array(value)) =>
        message.attribute_indices = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Mapping with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Mapping raise {
  let msg : Mapping = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.memory_start = reader |> @protobuf.async_read_uint64()
        (2, _) => msg.memory_limit = reader |> @protobuf.async_read_uint64()
        (3, _) => msg.file_offset = reader |> @protobuf.async_read_uint64()
        (4, _) => msg.filename_strindex = reader |> @protobuf.async_read_int32()
        (5, _) =>
          msg.attribute_indices.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Mapping with fn write(
  self : Mapping,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_uint64(self.memory_start)
  writer |> @protobuf.async_write_varint(16UL)
  writer |> @protobuf.async_write_uint64(self.memory_limit)
  writer |> @protobuf.async_write_varint(24UL)
  writer |> @protobuf.async_write_uint64(self.file_offset)
  writer |> @protobuf.async_write_varint(32UL)
  writer |> @protobuf.async_write_int32(self.filename_strindex)
  writer |> @protobuf.async_write_varint(42UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.async_write_int32(item)
  }
}

///|
#derive(Eq)
pub(all) struct Stack {
  mut location_indices : Array[Int32]
}

///|
pub impl @protobuf.Sized for Stack with fn size_of(self) {
  let mut size = 0U
  size += 1U +
    ({
      let size = self.location_indices
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Stack with fn default() -> Stack {
  { location_indices: [], }
}

///|
pub fn Stack::new(location_indices : Array[Int32]) -> Stack {
  { location_indices, }
}

///|
pub impl @protobuf.Read for Stack with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Stack raise {
  let msg : Stack = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) =>
          msg.location_indices.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Stack with fn write(
  self : Stack,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(10UL)
  let size = self.location_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.location_indices {
    writer |> @protobuf.write_int32(item)
  }
}

///|
pub impl ToJson for Stack with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.location_indices != Default::default() {
    json["locationIndices"] = Json(self.location_indices)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Stack with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Stack raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Stack"))
  }
  let message : Stack = Default::default()
  for key, value in obj {
    match (key, value) {
      ("locationIndices", Array(value)) =>
        message.location_indices = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Stack with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Stack raise {
  let msg : Stack = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) =>
          msg.location_indices.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Stack with fn write(
  self : Stack,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(10UL)
  let size = self.location_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.location_indices {
    writer |> @protobuf.async_write_int32(item)
  }
}

///|
#derive(Eq)
pub(all) struct Location {
  mut mapping_index : Int32
  mut address : UInt64
  mut lines : Array[Line]
  mut attribute_indices : Array[Int32]
}

///|
pub impl @protobuf.Sized for Location with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.mapping_index)
  size += 1U + @protobuf.size_of(self.address)
  for s in self.lines {
    let s = @protobuf.size_of(s)
    size += 1U + @protobuf.size_of(s) + s
  }
  size += 1U +
    ({
      let size = self.attribute_indices
        .iter()
        .map(@protobuf.size_of)
        .fold(init=0U, UInt32::add)
      @protobuf.size_of(size) + size
    })
  size
}

///|
pub impl Default for Location with fn default() -> Location {
  {
    mapping_index: Default::default(),
    address: Default::default(),
    lines: [],
    attribute_indices: [],
  }
}

///|
pub fn Location::new(
  mapping_index : Int32,
  address : UInt64,
  lines : Array[Line],
  attribute_indices : Array[Int32],
) -> Location {
  { mapping_index, address, lines, attribute_indices, }
}

///|
pub impl @protobuf.Read for Location with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Location raise {
  let msg : Location = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.mapping_index = reader |> @protobuf.read_int32()
        (2, _) => msg.address = reader |> @protobuf.read_uint64()
        (3, _) => msg.lines.push((reader |> @protobuf.read_message() : Line))
        (4, _) =>
          msg.attribute_indices.push_iter(
            (reader |> @protobuf.read_packed(@protobuf.read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Location with fn write(
  self : Location,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.mapping_index)
  writer |> @protobuf.write_varint(16UL)
  writer |> @protobuf.write_uint64(self.address)
  for item in self.lines {
    writer |> @protobuf.write_varint(26UL)
    writer |> @protobuf.write_uint32(@protobuf.size_of(item))
    @protobuf.Write::write(item, writer)
  }
  writer |> @protobuf.write_varint(34UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.write_int32(item)
  }
}

///|
pub impl ToJson for Location with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.mapping_index != Default::default() {
    json["mappingIndex"] = Json(self.mapping_index)
  }
  if self.address != Default::default() {
    json["address"] = Json(self.address)
  }
  if self.lines != Default::default() {
    json["lines"] = Json(self.lines)
  }
  if self.attribute_indices != Default::default() {
    json["attributeIndices"] = Json(self.attribute_indices)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Location with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Location raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Location"))
  }
  let message : Location = Default::default()
  for key, value in obj {
    match (key, value) {
      ("mappingIndex", value) =>
        message.mapping_index = @json.from_json(value, path~)
      ("address", value) => message.address = @json.from_json(value, path~)
      ("lines", Array(value)) =>
        message.lines = value.map(v => @json.from_json(v, path~))
      ("attributeIndices", Array(value)) =>
        message.attribute_indices = value.map(v => @json.from_json(v, path~))
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Location with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Location raise {
  let msg : Location = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.mapping_index = reader |> @protobuf.async_read_int32()
        (2, _) => msg.address = reader |> @protobuf.async_read_uint64()
        (3, _) =>
          msg.lines.push((reader |> @protobuf.async_read_message() : Line))
        (4, _) =>
          msg.attribute_indices.push_iter(
            (reader
            |> @protobuf.async_read_packed(@protobuf.async_read_int32, None)).iter(),
          )
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Location with fn write(
  self : Location,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.mapping_index)
  writer |> @protobuf.async_write_varint(16UL)
  writer |> @protobuf.async_write_uint64(self.address)
  for item in self.lines {
    writer |> @protobuf.async_write_varint(26UL)
    writer |> @protobuf.async_write_uint32(@protobuf.size_of(item))
    @protobuf.AsyncWrite::write(item, writer)
  }
  writer |> @protobuf.async_write_varint(34UL)
  let size = self.attribute_indices
    .iter()
    .map(@protobuf.size_of)
    .fold(init=0U, UInt32::add)
  writer |> @protobuf.async_write_uint32(size)
  for item in self.attribute_indices {
    writer |> @protobuf.async_write_int32(item)
  }
}

///|
#derive(Eq)
pub(all) struct Line {
  mut function_index : Int32
  mut line : Int64
  mut column : Int64
}

///|
pub impl @protobuf.Sized for Line with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.function_index)
  size += 1U + @protobuf.size_of(self.line)
  size += 1U + @protobuf.size_of(self.column)
  size
}

///|
pub impl Default for Line with fn default() -> Line {
  {
    function_index: Default::default(),
    line: Default::default(),
    column: Default::default(),
  }
}

///|
pub fn Line::new(function_index : Int32, line : Int64, column : Int64) -> Line {
  { function_index, line, column, }
}

///|
pub impl @protobuf.Read for Line with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Line raise {
  let msg : Line = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.function_index = reader |> @protobuf.read_int32()
        (2, _) => msg.line = reader |> @protobuf.read_int64()
        (3, _) => msg.column = reader |> @protobuf.read_int64()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Line with fn write(
  self : Line,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.function_index)
  writer |> @protobuf.write_varint(16UL)
  writer |> @protobuf.write_int64(self.line)
  writer |> @protobuf.write_varint(24UL)
  writer |> @protobuf.write_int64(self.column)
}

///|
pub impl ToJson for Line with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.function_index != Default::default() {
    json["functionIndex"] = Json(self.function_index)
  }
  if self.line != Default::default() {
    json["line"] = Json(self.line)
  }
  if self.column != Default::default() {
    json["column"] = Json(self.column)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Line with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Line raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Line"))
  }
  let message : Line = Default::default()
  for key, value in obj {
    match (key, value) {
      ("functionIndex", value) =>
        message.function_index = @json.from_json(value, path~)
      ("line", value) => message.line = @json.from_json(value, path~)
      ("column", value) => message.column = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Line with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Line raise {
  let msg : Line = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.function_index = reader |> @protobuf.async_read_int32()
        (2, _) => msg.line = reader |> @protobuf.async_read_int64()
        (3, _) => msg.column = reader |> @protobuf.async_read_int64()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Line with fn write(
  self : Line,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.function_index)
  writer |> @protobuf.async_write_varint(16UL)
  writer |> @protobuf.async_write_int64(self.line)
  writer |> @protobuf.async_write_varint(24UL)
  writer |> @protobuf.async_write_int64(self.column)
}

///|
#derive(Eq)
pub(all) struct Function {
  mut name_strindex : Int32
  mut system_name_strindex : Int32
  mut filename_strindex : Int32
  mut start_line : Int64
}

///|
pub impl @protobuf.Sized for Function with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.name_strindex)
  size += 1U + @protobuf.size_of(self.system_name_strindex)
  size += 1U + @protobuf.size_of(self.filename_strindex)
  size += 1U + @protobuf.size_of(self.start_line)
  size
}

///|
pub impl Default for Function with fn default() -> Function {
  {
    name_strindex: Default::default(),
    system_name_strindex: Default::default(),
    filename_strindex: Default::default(),
    start_line: Default::default(),
  }
}

///|
pub fn Function::new(
  name_strindex : Int32,
  system_name_strindex : Int32,
  filename_strindex : Int32,
  start_line : Int64,
) -> Function {
  { name_strindex, system_name_strindex, filename_strindex, start_line, }
}

///|
pub impl @protobuf.Read for Function with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> Function raise {
  let msg : Function = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.name_strindex = reader |> @protobuf.read_int32()
        (2, _) => msg.system_name_strindex = reader |> @protobuf.read_int32()
        (3, _) => msg.filename_strindex = reader |> @protobuf.read_int32()
        (4, _) => msg.start_line = reader |> @protobuf.read_int64()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for Function with fn write(
  self : Function,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.name_strindex)
  writer |> @protobuf.write_varint(16UL)
  writer |> @protobuf.write_int32(self.system_name_strindex)
  writer |> @protobuf.write_varint(24UL)
  writer |> @protobuf.write_int32(self.filename_strindex)
  writer |> @protobuf.write_varint(32UL)
  writer |> @protobuf.write_int64(self.start_line)
}

///|
pub impl ToJson for Function with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.name_strindex != Default::default() {
    json["nameStrindex"] = Json(self.name_strindex)
  }
  if self.system_name_strindex != Default::default() {
    json["systemNameStrindex"] = Json(self.system_name_strindex)
  }
  if self.filename_strindex != Default::default() {
    json["filenameStrindex"] = Json(self.filename_strindex)
  }
  if self.start_line != Default::default() {
    json["startLine"] = Json(self.start_line)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for Function with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> Function raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for Function"))
  }
  let message : Function = Default::default()
  for key, value in obj {
    match (key, value) {
      ("nameStrindex", value) =>
        message.name_strindex = @json.from_json(value, path~)
      ("systemNameStrindex", value) =>
        message.system_name_strindex = @json.from_json(value, path~)
      ("filenameStrindex", value) =>
        message.filename_strindex = @json.from_json(value, path~)
      ("startLine", value) => message.start_line = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for Function with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> Function raise {
  let msg : Function = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.name_strindex = reader |> @protobuf.async_read_int32()
        (2, _) =>
          msg.system_name_strindex = reader |> @protobuf.async_read_int32()
        (3, _) => msg.filename_strindex = reader |> @protobuf.async_read_int32()
        (4, _) => msg.start_line = reader |> @protobuf.async_read_int64()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for Function with fn write(
  self : Function,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.name_strindex)
  writer |> @protobuf.async_write_varint(16UL)
  writer |> @protobuf.async_write_int32(self.system_name_strindex)
  writer |> @protobuf.async_write_varint(24UL)
  writer |> @protobuf.async_write_int32(self.filename_strindex)
  writer |> @protobuf.async_write_varint(32UL)
  writer |> @protobuf.async_write_int64(self.start_line)
}

///|
#derive(Eq)
pub(all) struct KeyValueAndUnit {
  mut key_strindex : Int32
  mut value : @v1.AnyValue
  mut unit_strindex : Int32
}

///|
pub impl @protobuf.Sized for KeyValueAndUnit with fn size_of(self) {
  let mut size = 0U
  size += 1U + @protobuf.size_of(self.key_strindex)
  size += 1U +
    ({
      let size = @protobuf.size_of(self.value)
      @protobuf.size_of(size) + size
    })
  size += 1U + @protobuf.size_of(self.unit_strindex)
  size
}

///|
pub impl Default for KeyValueAndUnit with fn default() -> KeyValueAndUnit {
  {
    key_strindex: Default::default(),
    value: @v1.AnyValue::default(),
    unit_strindex: Default::default(),
  }
}

///|
pub fn KeyValueAndUnit::new(
  key_strindex : Int32,
  value : @v1.AnyValue,
  unit_strindex : Int32,
) -> KeyValueAndUnit {
  { key_strindex, value, unit_strindex, }
}

///|
pub impl @protobuf.Read for KeyValueAndUnit with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.Reader],
) -> KeyValueAndUnit raise {
  let msg : KeyValueAndUnit = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.read_tag()) {
        (1, _) => msg.key_strindex = reader |> @protobuf.read_int32()
        (2, _) =>
          msg.value = (reader |> @protobuf.read_message() : @v1.AnyValue)
        (3, _) => msg.unit_strindex = reader |> @protobuf.read_int32()
        (_, wire) => reader |> @protobuf.read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.Write for KeyValueAndUnit with fn write(
  self : KeyValueAndUnit,
  writer : &@protobuf.Writer,
) -> Unit raise {
  writer |> @protobuf.write_varint(8UL)
  writer |> @protobuf.write_int32(self.key_strindex)
  writer |> @protobuf.write_varint(18UL)
  writer |> @protobuf.write_uint32(@protobuf.size_of(self.value))
  @protobuf.Write::write(self.value, writer)
  writer |> @protobuf.write_varint(24UL)
  writer |> @protobuf.write_int32(self.unit_strindex)
}

///|
pub impl ToJson for KeyValueAndUnit with fn to_json(self) {
  let json : Map[String, Json] = Map([])
  if self.key_strindex != Default::default() {
    json["keyStrindex"] = Json(self.key_strindex)
  }
  if self.value != Default::default() {
    json["value"] = Json(self.value)
  }
  if self.unit_strindex != Default::default() {
    json["unitStrindex"] = Json(self.unit_strindex)
  }
  Json::object(json)
}

///|
pub impl @json.FromJson for KeyValueAndUnit with fn from_json(
  json : Json,
  path : @json.JsonPath,
) -> KeyValueAndUnit raise {
  guard json is Object(obj) else {
    raise JsonDecodeError((path, "Expected an object for KeyValueAndUnit"))
  }
  let message : KeyValueAndUnit = Default::default()
  for key, value in obj {
    match (key, value) {
      ("keyStrindex", value) =>
        message.key_strindex = @json.from_json(value, path~)
      ("value", value) => message.value = @json.from_json(value, path~)
      ("unitStrindex", value) =>
        message.unit_strindex = @json.from_json(value, path~)
      (key, _) => raise JsonDecodeError((path, "Unknown field " + key))
    }
  }
  message
}

///|
pub impl @protobuf.AsyncRead for KeyValueAndUnit with fn read_with_limit(
  reader : @protobuf.LimitedReader[&@protobuf.AsyncReader],
) -> KeyValueAndUnit raise {
  let msg : KeyValueAndUnit = Default::default()
  try {
    for ;; {
      match (reader |> @protobuf.async_read_tag()) {
        (1, _) => msg.key_strindex = reader |> @protobuf.async_read_int32()
        (2, _) =>
          msg.value = (reader |> @protobuf.async_read_message() : @v1.AnyValue)
        (3, _) => msg.unit_strindex = reader |> @protobuf.async_read_int32()
        (_, wire) => reader |> @protobuf.async_read_unknown(wire)
      }
    }
  } catch {
    @protobuf.EndOfStream => ()
    err => raise err
  }
  msg
}

///|
pub impl @protobuf.AsyncWrite for KeyValueAndUnit with fn write(
  self : KeyValueAndUnit,
  writer : &@protobuf.AsyncWriter,
) -> Unit raise {
  writer |> @protobuf.async_write_varint(8UL)
  writer |> @protobuf.async_write_int32(self.key_strindex)
  writer |> @protobuf.async_write_varint(18UL)
  writer |> @protobuf.async_write_uint32(@protobuf.size_of(self.value))
  @protobuf.AsyncWrite::write(self.value, writer)
  writer |> @protobuf.async_write_varint(24UL)
  writer |> @protobuf.async_write_int32(self.unit_strindex)
}

///|
pub extend ProfilesDictionary with Eq::{equal, not_equal}

///|
pub extend ProfilesDictionary with @protobuf.Sized::{size_of}

///|
pub extend ProfilesDictionary with Default::{default}

///|
pub extend ProfilesDictionary with @protobuf.Read::{read, read_with_limit}

///|
pub extend ProfilesDictionary with @protobuf.Write::{write}

///|
pub extend ProfilesDictionary with ToJson::{to_json}

///|
pub extend ProfilesDictionary with @json.FromJson::{from_json}

///|
pub extend ProfilesData with Eq::{equal, not_equal}

///|
pub extend ProfilesData with @protobuf.Sized::{size_of}

///|
pub extend ProfilesData with Default::{default}

///|
pub extend ProfilesData with @protobuf.Read::{read, read_with_limit}

///|
pub extend ProfilesData with @protobuf.Write::{write}

///|
pub extend ProfilesData with ToJson::{to_json}

///|
pub extend ProfilesData with @json.FromJson::{from_json}

///|
pub extend ResourceProfiles with Eq::{equal, not_equal}

///|
pub extend ResourceProfiles with @protobuf.Sized::{size_of}

///|
pub extend ResourceProfiles with Default::{default}

///|
pub extend ResourceProfiles with @protobuf.Read::{read, read_with_limit}

///|
pub extend ResourceProfiles with @protobuf.Write::{write}

///|
pub extend ResourceProfiles with ToJson::{to_json}

///|
pub extend ResourceProfiles with @json.FromJson::{from_json}

///|
pub extend ScopeProfiles with Eq::{equal, not_equal}

///|
pub extend ScopeProfiles with @protobuf.Sized::{size_of}

///|
pub extend ScopeProfiles with Default::{default}

///|
pub extend ScopeProfiles with @protobuf.Read::{read, read_with_limit}

///|
pub extend ScopeProfiles with @protobuf.Write::{write}

///|
pub extend ScopeProfiles with ToJson::{to_json}

///|
pub extend ScopeProfiles with @json.FromJson::{from_json}

///|
pub extend Profile with Eq::{equal, not_equal}

///|
pub extend Profile with @protobuf.Sized::{size_of}

///|
pub extend Profile with Default::{default}

///|
pub extend Profile with @protobuf.Read::{read, read_with_limit}

///|
pub extend Profile with @protobuf.Write::{write}

///|
pub extend Profile with ToJson::{to_json}

///|
pub extend Profile with @json.FromJson::{from_json}

///|
pub extend Link with Eq::{equal, not_equal}

///|
pub extend Link with @protobuf.Sized::{size_of}

///|
pub extend Link with Default::{default}

///|
pub extend Link with @protobuf.Read::{read, read_with_limit}

///|
pub extend Link with @protobuf.Write::{write}

///|
pub extend Link with ToJson::{to_json}

///|
pub extend Link with @json.FromJson::{from_json}

///|
pub extend ValueType with Eq::{equal, not_equal}

///|
pub extend ValueType with @protobuf.Sized::{size_of}

///|
pub extend ValueType with Default::{default}

///|
pub extend ValueType with @protobuf.Read::{read, read_with_limit}

///|
pub extend ValueType with @protobuf.Write::{write}

///|
pub extend ValueType with ToJson::{to_json}

///|
pub extend ValueType with @json.FromJson::{from_json}

///|
pub extend Sample with Eq::{equal, not_equal}

///|
pub extend Sample with @protobuf.Sized::{size_of}

///|
pub extend Sample with Default::{default}

///|
pub extend Sample with @protobuf.Read::{read, read_with_limit}

///|
pub extend Sample with @protobuf.Write::{write}

///|
pub extend Sample with ToJson::{to_json}

///|
pub extend Sample with @json.FromJson::{from_json}

///|
pub extend Mapping with Eq::{equal, not_equal}

///|
pub extend Mapping with @protobuf.Sized::{size_of}

///|
pub extend Mapping with Default::{default}

///|
pub extend Mapping with @protobuf.Read::{read, read_with_limit}

///|
pub extend Mapping with @protobuf.Write::{write}

///|
pub extend Mapping with ToJson::{to_json}

///|
pub extend Mapping with @json.FromJson::{from_json}

///|
pub extend Stack with Eq::{equal, not_equal}

///|
pub extend Stack with @protobuf.Sized::{size_of}

///|
pub extend Stack with Default::{default}

///|
pub extend Stack with @protobuf.Read::{read, read_with_limit}

///|
pub extend Stack with @protobuf.Write::{write}

///|
pub extend Stack with ToJson::{to_json}

///|
pub extend Stack with @json.FromJson::{from_json}

///|
pub extend Location with Eq::{equal, not_equal}

///|
pub extend Location with @protobuf.Sized::{size_of}

///|
pub extend Location with Default::{default}

///|
pub extend Location with @protobuf.Read::{read, read_with_limit}

///|
pub extend Location with @protobuf.Write::{write}

///|
pub extend Location with ToJson::{to_json}

///|
pub extend Location with @json.FromJson::{from_json}

///|
pub extend Line with Eq::{equal, not_equal}

///|
pub extend Line with @protobuf.Sized::{size_of}

///|
pub extend Line with Default::{default}

///|
pub extend Line with @protobuf.Read::{read, read_with_limit}

///|
pub extend Line with @protobuf.Write::{write}

///|
pub extend Line with ToJson::{to_json}

///|
pub extend Line with @json.FromJson::{from_json}

///|
pub extend Function with Eq::{equal, not_equal}

///|
pub extend Function with @protobuf.Sized::{size_of}

///|
pub extend Function with Default::{default}

///|
pub extend Function with @protobuf.Read::{read, read_with_limit}

///|
pub extend Function with @protobuf.Write::{write}

///|
pub extend Function with ToJson::{to_json}

///|
pub extend Function with @json.FromJson::{from_json}

///|
pub extend KeyValueAndUnit with Eq::{equal, not_equal}

///|
pub extend KeyValueAndUnit with @protobuf.Sized::{size_of}

///|
pub extend KeyValueAndUnit with Default::{default}

///|
pub extend KeyValueAndUnit with @protobuf.Read::{read, read_with_limit}

///|
pub extend KeyValueAndUnit with @protobuf.Write::{write}

///|
pub extend KeyValueAndUnit with ToJson::{to_json}

///|
pub extend KeyValueAndUnit with @json.FromJson::{from_json}
