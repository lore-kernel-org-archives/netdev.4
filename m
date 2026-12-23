Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028733;
	b=lQZVel9p6gG7T613v5UmFGSvwfKnmXPMBjGjYPgUtFFWsP/5/Xpmm9r4ph9vZagDO15v
	 hmRTeKhH2MzKtedHN1CMQ+6ZaXhY7UrFTQa0jLkNgEwH2X2/tT1H/HJpF59F021m8+mtf
	 xDZK8BnRXjJR7nAzvqGpYU2QbUIHAQrkcGl4vjR+bN19gO+x9geuNg9BpXdrRSqcWevEh
	 T67MttJn2y+tPD0+uucIKR3sp/FTZAK4HNuuPZhRPQD/tNwrYcsz8PghDhwGxQ907fK+p
	 NWc7QNr581Sist289xDSEodliTEJoZca0ALllm8D687yU0D3EpJP5p0b2R0dmdrdhMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SAJ37a2ECmif19SE+2tPyCYYq0gFFcbfZ7QgI4uOH/c=;
	b=ryzz/t1ko3xMr4+9bI/4zOFUmu+FeGsEAkUnZ2ve2Ms2ilPyiKr7iDf05keXrHzkaOs/
	 Z0tccCoOOgNYXBIRK6hGlAc8+5adLWwwck0fci3hIpcOB8ilqOMHDAD4D9NKj4D3dB/ey
	 ZndONAnl5hf7q/WY0/JS5nRgQqP2AJXOTcr7r0Kv1ZBLH9iR4NADu8i394tGlMJ62g2aW
	 Lw1oIcdzECV5JjycUzuJ4wkJ9FpG3OyvsF+PJS/pW3LEioAXOxTfiXIiLaEJrAqdFOAyA
	 7v+wsYxf35ee7W77BqVqlMhpXRg5OfDfyz7YWHpR4+5ATWj5o6YvMasJRw2oguDgk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RakRrX6L;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C26D606A338
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C26D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RakRrX6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798028734; x=1829564734;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SAJ37a2ECmif19SE+2tPyCYYq0gFFcbfZ7QgI4uOH/c=;
  b=RakRrX6LG1qgPCvF4fwEYa5jF/YGgv9Uuu/opEJHRl3VLgQReD9tgnQs
   6IvMY2jiOVFADtiVC4/wHNTFIwYZ4wvtWBzHrLTEd8g/zheWAELBdJESL
   CXlOgMkn2eetZdwGN1ydTAlwrvAqOa7mNygHvg3rYK1gPegnxL/ivVT7M
   HKcShSyf0lP+l32xGh2LOjYRF64evTKGbn1MMWAWIEsNa2Em98e0Pat8X
   PhjdRpgYQCOOH6RQdBigKLH/POrYkyJhah4xXfjjidkR782yZJnJnSH9Z
   3LV+tpznXYz6G/hYN30OVYuiqpcvJA1h6QYyu+47D3iHCnsz6/jowEAJK
   w==;
X-CSE-ConnectionGUID: enqS5l80RXmBFr9KhU9SEg==
X-CSE-MsgGUID: xwSWyWNDRjGjibHqj5VRcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7161845"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7161845"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:25:33 -0800
X-CSE-ConnectionGUID: wrADyvvYSCuZmWm3zqZo8A==
X-CSE-MsgGUID: vgJ4Fl+tQ4OngtsbKLTeHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19303491"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 04:25:27 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.158])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 67AD22FC45;
	Wed, 23 Dec 2026 12:25:25 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	Jiri Pirko <jiri@resnulli.us>,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jonathan Corbet <corbet@lwn.net>,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	jedrzej.jagielski@intel.com,
	anzaki@gmail.com,
	brett.creeley@amd.com,
	Petr Oros <poros@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [RFC net-next v9 10/13] devlink: add cmode to resources
Date: Wed, 23 Dec 2026 13:14:39 +0100
Message-ID: <20261223122453.121382-11-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
References: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The size of a devlink resource set by the user takes effect only on
the next reload, until then it is reported as size_new. That does not
fit resources that the driver could change right away, like the RSS
lookup tables, which ice hands out to its PFs and VFs.

Add a configuration mode (cmode) to resources, reusing the values of
enum devlink_param_cmode. Existing resources are "driverinit". A driver
may make a resource "runtime" with devl_resource_runtime_register() and
struct devlink_resource_ops, then DEVLINK_CMD_RESOURCE_SET calls its
.size_set() callback with the validated size, which applies the change
synchronously, or fails it with nothing changed. As for runtime params,
the driver owns the value: .size_get() reports the size. The size is
user config, the driver keeps it across device resets.
There is no size_new for runtime resources, and occ is still the
current use. A runtime resource must have no parent and no children,
as the sizes in a resource tree are validated with size_new.

A port resource can be made runtime too, with
devl_port_resource_runtime_register(), DEVLINK_CMD_RESOURCE_SET takes
DEVLINK_ATTR_PORT_INDEX to set it. Other port resources can't be set.

Report the new DEVLINK_ATTR_RESOURCE_CMODE for every device resource,
like params report the cmode of each value, and for runtime port
resources.

Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
RFC, Feb '25
https://lore.kernel.org/intel-wired-lan/20250219164410.35665-3-przemyslaw.kitszel@intel.com

v9:
 * struct devlink_resource_ops instead of two callbacks passed
   separately, with priv as the first argument (Jakub)
 * runtime port resources: devl_port_resource_runtime_register(), set
   with DEVLINK_CMD_RESOURCE_SET and DEVLINK_ATTR_PORT_INDEX, reported
   with their cmode; for the VF resources of ice (Jakub)
 * the driver keeps the size of a runtime resource across device
   resets, instead of going back to the default (Jakub)

v8:
 * DEVLINK_CMD_RESOURCE_SET doesn't take the cmode anymore, a resource
   has only one
 * don't report the cmode of port resources, DEVLINK_CMD_RESOURCE_SET
   can't set them (Sashiko)

v7:
 * rework: resource cmode instead of .occ_set(), occ is the current use
   again (Jakub); was "devlink: give user option to allocate resources",
   Alex's Reviewed-by dropped due to the rewrite
 * new DEVLINK_ATTR_RESOURCE_CMODE, reported for every resource, and
   checked when passed to DEVLINK_CMD_RESOURCE_SET
 * document runtime resources in devlink-resource.rst
---
 Documentation/netlink/specs/devlink.yaml      |  14 +-
 .../networking/devlink/devlink-resource.rst   |  18 +++
 include/net/devlink.h                         |  19 +++
 include/uapi/linux/devlink.h                  |   2 +
 net/devlink/netlink_gen.c                     |   3 +-
 net/devlink/resource.c                        | 138 ++++++++++++++++--
 6 files changed, 183 insertions(+), 11 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 5ff809eb6d44..53b08130c679 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -917,6 +917,15 @@ attribute-sets:
           Used with rate-set and rate-new to parent a rate object to a node on
           a different devlink instance, enabling cross-device rate scheduling.
           When absent, the parent node is resolved on the same instance.
+      -
+        name: resource-cmode
+        type: u8
+        enum: param-cmode
+        doc: |
+          Configuration mode of the resource, when a new size takes effect.
+          Runtime resources apply it immediately, others on driver reload.
+          Port resources report it only if they are runtime, others can't
+          be set.
 
   -
     name: dl-dev-stats
@@ -1240,6 +1249,8 @@ attribute-sets:
         name: resource-unit
       -
         name: resource-occ
+      -
+        name: resource-cmode
       -
         name: pad
 
@@ -1905,13 +1916,14 @@ operations:
       dont-validate: [strict]
       flags: [admin-perm]
       do:
-        pre: devlink-nl-pre-doit
+        pre: devlink-nl-pre-doit-port-optional
         post: devlink-nl-post-doit
         request:
           attributes:
             - bus-name
             - dev-name
             - index
+            - port-index
             - resource-id
             - resource-size
 
diff --git a/Documentation/networking/devlink/devlink-resource.rst b/Documentation/networking/devlink/devlink-resource.rst
index b7172d94b2c6..948aa95afe34 100644
--- a/Documentation/networking/devlink/devlink-resource.rst
+++ b/Documentation/networking/devlink/devlink-resource.rst
@@ -75,6 +75,24 @@ attribute, which represents the pending change in size. For example:
 Note that changes in resource size may require a device reload to properly
 take effect.
 
+Runtime Resources
+=================
+
+The configuration mode (``cmode``) of a resource tells when a new size takes
+effect. The default, ``driverinit``, is described above. A driver may register
+a resource as ``runtime`` with ``devl_resource_runtime_register()``, then
+a new size takes effect immediately: the driver applies it right away, or
+fails the request with nothing changed.
+
+The driver owns the size of a ``runtime`` resource. There is no ``size_new``,
+``size`` is the current size reported by the driver, which keeps it across
+device resets. ``occ`` stays the current usage, if the driver reports it.
+
+Every device-level resource reports its cmode in
+``DEVLINK_ATTR_RESOURCE_CMODE``, like params report the cmode of each value.
+A port-level resource can be set only if it is ``runtime``
+(``devl_port_resource_runtime_register()``), others report no cmode.
+
 Port-level Resources and Full Dump
 ==================================
 
diff --git a/include/net/devlink.h b/include/net/devlink.h
index 98bdde4f72ca..5c3589839e08 100644
--- a/include/net/devlink.h
+++ b/include/net/devlink.h
@@ -421,6 +421,17 @@ devlink_resource_size_params_init(struct devlink_resource_size_params *size_para
 
 typedef u64 devlink_resource_occ_get_t(void *priv);
 
+/**
+ * struct devlink_resource_ops - callbacks of a runtime resource
+ * @size_get: report the current size
+ * @size_set: apply a new size, which fits the size parameters of
+ *	      the resource, or fail with nothing changed
+ */
+struct devlink_resource_ops {
+	u64 (*size_get)(void *priv);
+	int (*size_set)(void *priv, u64 size, struct netlink_ext_ack *extack);
+};
+
 #define DEVLINK_RESOURCE_ID_PARENT_TOP 0
 
 #define DEVLINK_RESOURCE_GENERIC_NAME_PORTS "physical_ports"
@@ -1959,6 +1970,14 @@ void devl_resource_occ_get_register(struct devlink *devlink,
 				    void *occ_get_priv);
 void devl_resource_occ_get_unregister(struct devlink *devlink,
 				      u64 resource_id);
+void devl_resource_runtime_register(struct devlink *devlink, u64 resource_id,
+				    const struct devlink_resource_ops *ops,
+				    void *priv);
+void
+devl_port_resource_runtime_register(struct devlink_port *devlink_port,
+				    u64 resource_id,
+				    const struct devlink_resource_ops *ops,
+				    void *priv);
 int devl_params_register(struct devlink *devlink,
 			 const struct devlink_param *params,
 			 size_t params_count);
diff --git a/include/uapi/linux/devlink.h b/include/uapi/linux/devlink.h
index a6801feb7744..599fe8ecf512 100644
--- a/include/uapi/linux/devlink.h
+++ b/include/uapi/linux/devlink.h
@@ -650,6 +650,8 @@ enum devlink_attr {
 
 	DEVLINK_ATTR_PARENT_DEV,		/* nested */
 
+	DEVLINK_ATTR_RESOURCE_CMODE,		/* u8 */
+
 	/* Add new attributes above here, update the spec in
 	 * Documentation/netlink/specs/devlink.yaml and re-generate
 	 * net/devlink/netlink_gen.c.
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index 37f9ea65e1b5..34a2dcc26fa3 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -219,6 +219,7 @@ static const struct nla_policy devlink_resource_set_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
 	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
 	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
+	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
 	[DEVLINK_ATTR_RESOURCE_ID] = { .type = NLA_U64, },
 	[DEVLINK_ATTR_RESOURCE_SIZE] = { .type = NLA_U64, },
 };
@@ -719,7 +720,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_RESOURCE_SET,
 		.validate	= GENL_DONT_VALIDATE_STRICT,
-		.pre_doit	= devlink_nl_pre_doit,
+		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_resource_set_doit,
 		.post_doit	= devlink_nl_post_doit,
 		.policy		= devlink_resource_set_nl_policy,
diff --git a/net/devlink/resource.c b/net/devlink/resource.c
index c3cfda7ea070..85f3355f40c6 100644
--- a/net/devlink/resource.c
+++ b/net/devlink/resource.c
@@ -20,6 +20,9 @@
  * @resource_list: list of child resources
  * @occ_get: occupancy getter callback
  * @occ_get_priv: occupancy getter callback priv
+ * @cmode: configuration mode, when a new size takes effect
+ * @ops: callbacks of a runtime resource
+ * @priv: priv of @ops
  */
 struct devlink_resource {
 	const char *name;
@@ -33,6 +36,9 @@ struct devlink_resource {
 	struct list_head resource_list;
 	devlink_resource_occ_get_t *occ_get;
 	void *occ_get_priv;
+	enum devlink_param_cmode cmode;
+	const struct devlink_resource_ops *ops;
+	void *priv;
 };
 
 static struct devlink_resource *
@@ -117,26 +123,45 @@ devlink_resource_validate_size(struct devlink_resource *resource, u64 size,
 
 int devlink_nl_resource_set_doit(struct sk_buff *skb, struct genl_info *info)
 {
-	struct devlink *devlink = devlink_nl_ctx(info)->devlink;
+	struct devlink_nl_ctx *ctx = devlink_nl_ctx(info);
+	struct devlink *devlink = ctx->devlink;
+	struct devlink_port *devlink_port;
 	struct devlink_resource *resource;
+	struct list_head *resource_list;
 	u64 resource_id;
 	u64 size;
 	int err;
 
 	if (GENL_REQ_ATTR_CHECK(info, DEVLINK_ATTR_RESOURCE_ID) ||
 	    GENL_REQ_ATTR_CHECK(info, DEVLINK_ATTR_RESOURCE_SIZE))
 		return -EINVAL;
 	resource_id = nla_get_u64(info->attrs[DEVLINK_ATTR_RESOURCE_ID]);
 
-	resource = devlink_resource_find(devlink, NULL, resource_id);
+	devlink_port = ctx->devlink_port;
+	if (info->attrs[DEVLINK_ATTR_PORT_INDEX] && !devlink_port)
+		return -ENODEV;
+
+	resource_list = devlink_port ?
+		&devlink_port->resource_list : &devlink->resource_list;
+	resource = __devlink_resource_find(resource_list, NULL, resource_id);
 	if (!resource)
 		return -EINVAL;
 
+	if (devlink_port && resource->cmode != DEVLINK_PARAM_CMODE_RUNTIME) {
+		NL_SET_ERR_MSG(info->extack,
+			       "Only runtime port resources can be set");
+		return -EOPNOTSUPP;
+	}
+
 	size = nla_get_u64(info->attrs[DEVLINK_ATTR_RESOURCE_SIZE]);
 	err = devlink_resource_validate_size(resource, size, info->extack);
 	if (err)
 		return err;
 
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME)
+		return resource->ops->size_set(resource->priv, size,
+					       info->extack);
+
 	resource->size_new = size;
 	devlink_resource_validate_children(resource);
 	if (resource->parent)
@@ -171,8 +196,15 @@ static int devlink_resource_occ_put(struct devlink_resource *resource,
 				  resource->occ_get(resource->occ_get_priv));
 }
 
+static u64 devlink_resource_size(struct devlink_resource *resource)
+{
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME)
+		return resource->ops->size_get(resource->priv);
+	return resource->size;
+}
+
 static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
-				struct devlink_resource *resource)
+				struct devlink_resource *resource, bool port)
 {
 	struct devlink_resource *child_resource;
 	struct nlattr *child_resource_attr;
@@ -183,9 +215,14 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 		return -EMSGSIZE;
 
 	if (nla_put_string(skb, DEVLINK_ATTR_RESOURCE_NAME, resource->name) ||
-	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE, resource->size) ||
+	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE,
+			       devlink_resource_size(resource)) ||
 	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_ID, resource->id))
 		goto nla_put_failure;
+	/* only runtime port resources can be set */
+	if ((!port || resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME) &&
+	    nla_put_u8(skb, DEVLINK_ATTR_RESOURCE_CMODE, resource->cmode))
+		goto nla_put_failure;
 	if (resource->size != resource->size_new &&
 	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE_NEW,
 			       resource->size_new))
@@ -207,7 +244,7 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 		goto nla_put_failure;
 
 	list_for_each_entry(child_resource, &resource->resource_list, list) {
-		if (devlink_resource_put(devlink, skb, child_resource))
+		if (devlink_resource_put(devlink, skb, child_resource, port))
 			goto resource_put_failure;
 	}
 
@@ -226,7 +263,7 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 static int devlink_resource_list_fill(struct sk_buff *skb,
 				      struct devlink *devlink,
 				      struct list_head *resource_list_head,
-				      int *idx)
+				      int *idx, bool port)
 {
 	struct devlink_resource *resource;
 	int i = 0;
@@ -237,7 +274,7 @@ static int devlink_resource_list_fill(struct sk_buff *skb,
 			i++;
 			continue;
 		}
-		err = devlink_resource_put(devlink, skb, resource);
+		err = devlink_resource_put(devlink, skb, resource, port);
 		if (err) {
 			*idx = i;
 			return err;
@@ -295,7 +332,8 @@ static int devlink_resource_fill(struct genl_info *info,
 	incomplete = false;
 	i = 0;
 	list_for_each_entry_from(resource, resource_list, list) {
-		err = devlink_resource_put(devlink, skb, resource);
+		err = devlink_resource_put(devlink, skb, resource,
+					   devlink_port);
 		if (err) {
 			if (!i)
 				goto err_resource_put;
@@ -378,7 +416,8 @@ devlink_resource_dump_fill_one(struct sk_buff *skb, struct devlink *devlink,
 	if (!resources_attr)
 		goto nla_put_failure;
 
-	err = devlink_resource_list_fill(skb, devlink, resource_list, idx);
+	err = devlink_resource_list_fill(skb, devlink, resource_list, idx,
+					 devlink_port);
 	if (err) {
 		if (*idx == start_idx)
 			goto resource_list_cancel;
@@ -514,6 +553,11 @@ __devl_resource_register(struct devlink *devlink,
 							  NULL,
 							  parent_resource_id);
 		if (parent_resource) {
+			if (WARN_ON(parent_resource->cmode ==
+				    DEVLINK_PARAM_CMODE_RUNTIME)) {
+				kfree(resource);
+				return -EINVAL;
+			}
 			resource_list = &parent_resource->resource_list;
 			resource->parent = parent_resource;
 		} else {
@@ -527,6 +571,7 @@ __devl_resource_register(struct devlink *devlink,
 	resource->size_new = resource_size;
 	resource->id = resource_id;
 	resource->size_valid = true;
+	resource->cmode = DEVLINK_PARAM_CMODE_DRIVERINIT;
 	memcpy(&resource->size_params, params, sizeof(resource->size_params));
 	INIT_LIST_HEAD(&resource->resource_list);
 	list_add_tail(&resource->list, resource_list);
@@ -622,6 +667,8 @@ EXPORT_SYMBOL_GPL(devlink_resources_unregister);
  * @devlink: devlink
  * @resource_id: the requested resource id
  * @p_resource_size: ptr to update
+ *
+ * For a runtime resource, just get the size from its size_get() callback.
  */
 int devl_resource_size_get(struct devlink *devlink,
 			   u64 resource_id,
@@ -634,6 +681,10 @@ int devl_resource_size_get(struct devlink *devlink,
 	resource = devlink_resource_find(devlink, NULL, resource_id);
 	if (!resource)
 		return -EINVAL;
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME) {
+		*p_resource_size = resource->ops->size_get(resource->priv);
+		return 0;
+	}
 	*p_resource_size = resource->size_new;
 	resource->size = resource->size_new;
 	return 0;
@@ -690,6 +741,75 @@ void devl_resource_occ_get_unregister(struct devlink *devlink,
 }
 EXPORT_SYMBOL_GPL(devl_resource_occ_get_unregister);
 
+static void
+__devl_resource_runtime_register(struct devlink *devlink,
+				 struct list_head *resource_list_head,
+				 u64 resource_id,
+				 const struct devlink_resource_ops *ops,
+				 void *priv)
+{
+	struct devlink_resource *resource;
+
+	lockdep_assert_held(&devlink->lock);
+
+	resource = __devlink_resource_find(resource_list_head, NULL, resource_id);
+	if (WARN_ON(!resource || !ops || !ops->size_get || !ops->size_set))
+		return;
+	if (WARN_ON(resource->parent || !list_empty(&resource->resource_list)))
+		return;
+	WARN_ON(resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME);
+
+	resource->cmode = DEVLINK_PARAM_CMODE_RUNTIME;
+	resource->ops = ops;
+	resource->priv = priv;
+}
+
+/**
+ * devl_resource_runtime_register - make the resource size runtime configurable
+ *
+ * @devlink: devlink
+ * @resource_id: resource id
+ * @ops: size callbacks
+ * @priv: priv of @ops
+ *
+ * A new size of a runtime resource takes effect immediately: @ops->size_set
+ * is called with a size that fits the size parameters of the resource, and
+ * must either apply it, or fail with nothing changed. The driver owns the
+ * size, @ops->size_get reports it. Both callbacks are called with the instance
+ * lock held. The resource must have no parent and no children.
+ */
+void devl_resource_runtime_register(struct devlink *devlink, u64 resource_id,
+				    const struct devlink_resource_ops *ops,
+				    void *priv)
+{
+	__devl_resource_runtime_register(devlink, &devlink->resource_list,
+					 resource_id, ops, priv);
+}
+EXPORT_SYMBOL_GPL(devl_resource_runtime_register);
+
+/**
+ * devl_port_resource_runtime_register - make the port resource size runtime
+ *					 configurable
+ *
+ * @devlink_port: devlink port
+ * @resource_id: resource id
+ * @ops: size callbacks
+ * @priv: priv of @ops
+ *
+ * Like devl_resource_runtime_register(), but for a port resource.
+ */
+void
+devl_port_resource_runtime_register(struct devlink_port *devlink_port,
+				    u64 resource_id,
+				    const struct devlink_resource_ops *ops,
+				    void *priv)
+{
+	__devl_resource_runtime_register(devlink_port->devlink,
+					 &devlink_port->resource_list,
+					 resource_id, ops, priv);
+}
+EXPORT_SYMBOL_GPL(devl_port_resource_runtime_register);
+
 /**
  * devl_port_resource_register - devlink port resource register
  *
-- 
2.51.1

