Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025895;
	b=zpIB8Uqbyalc+tAyOe/Qn5z5jYPAMTAItT1slWWVB3/YT7/GuFRMNktT1D3/8pmr3b/5
	 vE232cc6W5LUxeXIy4xw0jYEQsY+iJEE55w3kNvw1RAOZOqXv+nxpXdJmfEw+0+nbYM4J
	 bfg+iNVF3O6NhbGeBMFC6eycPbd7TFViYnxGgyc2OwsUpAtoncPFnGkD13iH5WI1BfDzq
	 BC1Vd+oCc3VAR87WfC/1bp1iBzAhrxtfeA7aKMERMkASjJrpkq87pSiatIoSrhtN1ejlz
	 9w6G0PruyfvLPSrlzxxy5r/66ou5L3qFQkWzy7RZo3dU7OkCmZkZVRzAvaQnDs+vpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025895;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yug0iLhBqlrF4zsMygL80OSm+2IODpFzhXpb3dq6Xic=;
	b=cx7THhzilgwym4h0MZFwGlo/3GN6lknsrkgSIqJXXrUMxotQSpjKtjeCeUR1qghaOg3V
	 F3GsP1Gj9kw9PMYLcfpQgeQlLcfW/LGVI9A7NbQ/FsamoVNyI8MeCtKIanJLo/BHWcoxL
	 HD7TSpUKCxINEyL4UZZ7tuNMfSekpMbcXkyG3hQLH+r872oJLWIMz9xuDrkbTj+Iqi5Ua
	 Gg8fnWh1Cxd6opgbg7O39V4GJgRk5xkhLO0RPoNhXQNNJindXox4ECDx3fsgepMoqZH6H
	 rP4NnEANRf+mNIO6YQfA5ndD8o1UNIMqTzh76gW/c2o9DXmmpSBopaybh48dz1XX9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIX4zrXc;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA26606A338
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA26606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIX4zrXc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025895; x=1828561895;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Yug0iLhBqlrF4zsMygL80OSm+2IODpFzhXpb3dq6Xic=;
  b=NIX4zrXcVAB3RhfUpgErpYH+HZAgwGyU8NWxhd1OW2GjKsf/7cXlSdiw
   dwN3Z8Jia4rI+BgtPascrahU/yMa7MWRQPYb4VcRHY+fTvvF1VoxdDvbY
   1yUe1xj2AdPbizw438yYDbr7pCwNPWje44x9YlMJ2UyHaNU7k1eYMaJM9
   7ns4V9h/moJG3RKxvpX/VnJPVeva5vR8X7Av6/bgZHVSUH0vGh/9d1Fqc
   a7x7nn5Agm/P6xEb06TQm5uajfEUKr1jXWN5i7eanZS66y+9KTMVkBIU5
   jJ6GJClREmCN1sYMNxxG/evyO0CkXjglVNHW8w5vICweig9rP/eqesYoN
   w==;
X-CSE-ConnectionGUID: M8VIC5uNR7SMogIPvbg6kg==
X-CSE-MsgGUID: eqRPTKABR3+iB2weMNyC1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6004908"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6004908"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:51:35 -0800
X-CSE-ConnectionGUID: n3Te0zQoQYKnnGTAIVnqeQ==
X-CSE-MsgGUID: vr5KEa8JRl+KHDT779nJCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16168692"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 13:51:29 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.142])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 70421332B2;
	Fri, 11 Dec 2026 21:51:27 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jiri Pirko <jiri@resnulli.us>,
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
	cratiu@nvidia.com,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net-next v8 12/15] devlink: add cmode to resources
Date: Fri, 11 Dec 2026 22:46:20 +0100
Message-ID: <20261211215053.87951-13-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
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
may make a resource "runtime" with devl_resource_runtime_register(),
then DEVLINK_CMD_RESOURCE_SET calls its .size_set() callback with the
validated size, which applies the change synchronously, or fails it
with nothing changed. As for runtime params, the driver owns the value:
.size_get() reports the size, so it stays correct also when the driver
changes it on its own, e.g. when a device reset restores the default.
There is no size_new for runtime resources, and occ is still the
current use. A runtime resource must have no parent and no children,
as the sizes in a resource tree are validated with size_new.

Report the new DEVLINK_ATTR_RESOURCE_CMODE for every device resource,
like params report the cmode of each value. Port resources can't be set,
so they don't report it.

Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
RFC, Feb '25
https://lore.kernel.org/intel-wired-lan/20250219164410.35665-3-przemyslaw.kitszel@intel.com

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
 Documentation/netlink/specs/devlink.yaml      | 10 ++
 .../networking/devlink/devlink-resource.rst   | 18 ++++
 include/net/devlink.h                         |  8 ++
 include/uapi/linux/devlink.h                  |  2 +
 net/devlink/resource.c                        | 91 +++++++++++++++++--
 5 files changed, 122 insertions(+), 7 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 5ff809eb6d44..e66be4917dcd 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -917,6 +917,14 @@ attribute-sets:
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
+          Not reported for port resources, they can't be set.
 
   -
     name: dl-dev-stats
@@ -1240,6 +1248,8 @@ attribute-sets:
         name: resource-unit
       -
         name: resource-occ
+      -
+        name: resource-cmode
       -
         name: pad
 
diff --git a/Documentation/networking/devlink/devlink-resource.rst b/Documentation/networking/devlink/devlink-resource.rst
index b7172d94b2c6..fca148e0e710 100644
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
+``size`` is the current size reported by the driver, which may also change it
+on its own, e.g. a device reset may restore the default size. ``occ`` stays
+the current usage, if the driver reports it.
+
+Every device-level resource reports its cmode in
+``DEVLINK_ATTR_RESOURCE_CMODE``, like params report the cmode of each value.
+Port-level resources can't be set, they report no cmode.
+
 Port-level Resources and Full Dump
 ==================================
 
diff --git a/include/net/devlink.h b/include/net/devlink.h
index 98bdde4f72ca..dc9a642796f2 100644
--- a/include/net/devlink.h
+++ b/include/net/devlink.h
@@ -420,6 +420,10 @@ devlink_resource_size_params_init(struct devlink_resource_size_params *size_para
 }
 
 typedef u64 devlink_resource_occ_get_t(void *priv);
+typedef u64 devlink_resource_size_get_t(void *priv);
+typedef int devlink_resource_size_set_t(u64 size,
+					struct netlink_ext_ack *extack,
+					void *priv);
 
 #define DEVLINK_RESOURCE_ID_PARENT_TOP 0
 
@@ -1959,6 +1963,10 @@ void devl_resource_occ_get_register(struct devlink *devlink,
 				    void *occ_get_priv);
 void devl_resource_occ_get_unregister(struct devlink *devlink,
 				      u64 resource_id);
+void devl_resource_runtime_register(struct devlink *devlink, u64 resource_id,
+				    devlink_resource_size_get_t *size_get,
+				    devlink_resource_size_set_t *size_set,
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
diff --git a/net/devlink/resource.c b/net/devlink/resource.c
index c3cfda7ea070..f77e41e3e73b 100644
--- a/net/devlink/resource.c
+++ b/net/devlink/resource.c
@@ -20,6 +20,10 @@
  * @resource_list: list of child resources
  * @occ_get: occupancy getter callback
  * @occ_get_priv: occupancy getter callback priv
+ * @cmode: configuration mode, when a new size takes effect
+ * @size_get: size getter callback of a runtime resource
+ * @size_set: size setter callback of a runtime resource
+ * @size_priv: size callbacks priv
  */
 struct devlink_resource {
 	const char *name;
@@ -33,6 +37,10 @@ struct devlink_resource {
 	struct list_head resource_list;
 	devlink_resource_occ_get_t *occ_get;
 	void *occ_get_priv;
+	enum devlink_param_cmode cmode;
+	devlink_resource_size_get_t *size_get;
+	devlink_resource_size_set_t *size_set;
+	void *size_priv;
 };
 
 static struct devlink_resource *
@@ -137,6 +145,10 @@ int devlink_nl_resource_set_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err)
 		return err;
 
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME)
+		return resource->size_set(size, info->extack,
+					  resource->size_priv);
+
 	resource->size_new = size;
 	devlink_resource_validate_children(resource);
 	if (resource->parent)
@@ -171,8 +183,15 @@ static int devlink_resource_occ_put(struct devlink_resource *resource,
 				  resource->occ_get(resource->occ_get_priv));
 }
 
+static u64 devlink_resource_size(struct devlink_resource *resource)
+{
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME)
+		return resource->size_get(resource->size_priv);
+	return resource->size;
+}
+
 static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
-				struct devlink_resource *resource)
+				struct devlink_resource *resource, bool port)
 {
 	struct devlink_resource *child_resource;
 	struct nlattr *child_resource_attr;
@@ -183,9 +202,14 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 		return -EMSGSIZE;
 
 	if (nla_put_string(skb, DEVLINK_ATTR_RESOURCE_NAME, resource->name) ||
-	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE, resource->size) ||
+	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE,
+			       devlink_resource_size(resource)) ||
 	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_ID, resource->id))
 		goto nla_put_failure;
+	/* port resources can't be set */
+	if (!port &&
+	    nla_put_u8(skb, DEVLINK_ATTR_RESOURCE_CMODE, resource->cmode))
+		goto nla_put_failure;
 	if (resource->size != resource->size_new &&
 	    devlink_nl_put_u64(skb, DEVLINK_ATTR_RESOURCE_SIZE_NEW,
 			       resource->size_new))
@@ -207,7 +231,7 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 		goto nla_put_failure;
 
 	list_for_each_entry(child_resource, &resource->resource_list, list) {
-		if (devlink_resource_put(devlink, skb, child_resource))
+		if (devlink_resource_put(devlink, skb, child_resource, port))
 			goto resource_put_failure;
 	}
 
@@ -226,7 +250,7 @@ static int devlink_resource_put(struct devlink *devlink, struct sk_buff *skb,
 static int devlink_resource_list_fill(struct sk_buff *skb,
 				      struct devlink *devlink,
 				      struct list_head *resource_list_head,
-				      int *idx)
+				      int *idx, bool port)
 {
 	struct devlink_resource *resource;
 	int i = 0;
@@ -237,7 +261,7 @@ static int devlink_resource_list_fill(struct sk_buff *skb,
 			i++;
 			continue;
 		}
-		err = devlink_resource_put(devlink, skb, resource);
+		err = devlink_resource_put(devlink, skb, resource, port);
 		if (err) {
 			*idx = i;
 			return err;
@@ -295,7 +319,8 @@ static int devlink_resource_fill(struct genl_info *info,
 	incomplete = false;
 	i = 0;
 	list_for_each_entry_from(resource, resource_list, list) {
-		err = devlink_resource_put(devlink, skb, resource);
+		err = devlink_resource_put(devlink, skb, resource,
+					   devlink_port);
 		if (err) {
 			if (!i)
 				goto err_resource_put;
@@ -378,7 +403,8 @@ devlink_resource_dump_fill_one(struct sk_buff *skb, struct devlink *devlink,
 	if (!resources_attr)
 		goto nla_put_failure;
 
-	err = devlink_resource_list_fill(skb, devlink, resource_list, idx);
+	err = devlink_resource_list_fill(skb, devlink, resource_list, idx,
+					 devlink_port);
 	if (err) {
 		if (*idx == start_idx)
 			goto resource_list_cancel;
@@ -514,6 +540,11 @@ __devl_resource_register(struct devlink *devlink,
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
@@ -527,6 +558,7 @@ __devl_resource_register(struct devlink *devlink,
 	resource->size_new = resource_size;
 	resource->id = resource_id;
 	resource->size_valid = true;
+	resource->cmode = DEVLINK_PARAM_CMODE_DRIVERINIT;
 	memcpy(&resource->size_params, params, sizeof(resource->size_params));
 	INIT_LIST_HEAD(&resource->resource_list);
 	list_add_tail(&resource->list, resource_list);
@@ -622,6 +654,8 @@ EXPORT_SYMBOL_GPL(devlink_resources_unregister);
  * @devlink: devlink
  * @resource_id: the requested resource id
  * @p_resource_size: ptr to update
+ *
+ * For a runtime resource, just get the size from its size_get() callback.
  */
 int devl_resource_size_get(struct devlink *devlink,
 			   u64 resource_id,
@@ -634,6 +668,10 @@ int devl_resource_size_get(struct devlink *devlink,
 	resource = devlink_resource_find(devlink, NULL, resource_id);
 	if (!resource)
 		return -EINVAL;
+	if (resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME) {
+		*p_resource_size = resource->size_get(resource->size_priv);
+		return 0;
+	}
 	*p_resource_size = resource->size_new;
 	resource->size = resource->size_new;
 	return 0;
@@ -690,6 +728,45 @@ void devl_resource_occ_get_unregister(struct devlink *devlink,
 }
 EXPORT_SYMBOL_GPL(devl_resource_occ_get_unregister);
 
+/**
+ * devl_resource_runtime_register - make the resource size runtime configurable
+ *
+ * @devlink: devlink
+ * @resource_id: resource id
+ * @size_get: size getter callback
+ * @size_set: size setter callback
+ * @priv: size callbacks priv
+ *
+ * A new size of a runtime resource takes effect immediately: @size_set is
+ * called with a size that fits the size parameters of the resource, and must
+ * either apply it, or fail with nothing changed. The driver owns the size,
+ * @size_get reports it, also after the driver changed it on its own, e.g. when
+ * a device reset restored the default. Both callbacks are called with
+ * the instance lock held. The resource must have no parent and no children.
+ */
+void devl_resource_runtime_register(struct devlink *devlink, u64 resource_id,
+				    devlink_resource_size_get_t *size_get,
+				    devlink_resource_size_set_t *size_set,
+				    void *priv)
+{
+	struct devlink_resource *resource;
+
+	lockdep_assert_held(&devlink->lock);
+
+	resource = devlink_resource_find(devlink, NULL, resource_id);
+	if (WARN_ON(!resource || !size_get || !size_set))
+		return;
+	if (WARN_ON(resource->parent || !list_empty(&resource->resource_list)))
+		return;
+	WARN_ON(resource->cmode == DEVLINK_PARAM_CMODE_RUNTIME);
+
+	resource->cmode = DEVLINK_PARAM_CMODE_RUNTIME;
+	resource->size_get = size_get;
+	resource->size_set = size_set;
+	resource->size_priv = priv;
+}
+EXPORT_SYMBOL_GPL(devl_resource_runtime_register);
+
 /**
  * devl_port_resource_register - devlink port resource register
  *
-- 
2.51.1

