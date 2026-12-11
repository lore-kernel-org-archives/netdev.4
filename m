Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025873;
	b=d93LHWl2bw232clX+qZ1hzYutJVBUpc7a2WfNyScRnROLJJB7JtiZi4Q2TA+8iWIIjbH
	 UhsEXYvEWoWPwVQtWTxs6oF2r/1yKgxckGn02VL+BjVHXpzrXkSKVTTV+G6L+0d9f+XBn
	 Oko7G9sU2gK+AnZXxoPqyyp0gA7eKpX55Clf/iYdVsBvbpl02w/vuJLGvdIlgoHmEdvDz
	 PGKNd8edY4IgRM2oEFu7F7OUNQ7PwWgRb2gxtpdkiA8ek6S5lIlbMNlSX6vH70RLVv8Zs
	 rc+vjOhEafD9wUso3LVRp8p92zWcJCtTPH+dh56z508CFXW/zTXKpm2csuy3ryhZ6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025873;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZqFl4KWzjnPMhknFNTGm3tR2NRxxgWSV9WGLrXvnKRY=;
	b=cfkQfhBkA1eqCDUdlUrRRDZ/ov/E+V/+DHLwbiL8m5JW8KLWuIBfykd+yiADVDhx43tr
	 jsQE/eO3VVVOxid9CAhOGj5x+Qh2p6XDXJQ9nWHqwZivrdCuCWqe2HiZvBieJOlEuyTQC
	 hokNox8wgYv5ATgACiQ6Go76ospLwis7g8ry0rXuLDO6i5gENlgpkzpdJGQ3pH6QNsxrt
	 TBuQvpVo4nys9EcrWJHuVZlt0zSu7L2ivA5eobbfMcmWRK7hIau/cwVWvSsmhzQMUxIuO
	 05bYrdo11QfXnbDgiYFQaNI0Q+L1JEWKXCmh3A1uU2VU5tbQjXw8XAN1klwAHqRRi4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AyKFZTWk;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060AC606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060AC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AyKFZTWk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025874; x=1828561874;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ZqFl4KWzjnPMhknFNTGm3tR2NRxxgWSV9WGLrXvnKRY=;
  b=AyKFZTWk51ReUeyTqHbljuV4iQwLIZsaQzrAzPSocJ44ZBInyiUzFqnb
   WZKRrhOebU6DEp/enhGvqN0Kk+XAJvkVMaphzib++/sIUYLsbg5X9Sj82
   GE9Nf1xvOJDY8R6cJuZFSTfkTpw4mO1yHAO4RBCPGaZxP+y5jAg/wi+jp
   QhZnveq0nHxP9mzu2eUUSIvnZqHJ4ReTsvhCis39Q6NlVFmo8zR3sZjPY
   j5O6KWSo1R23Pc8V1yi84k1AHPKWKJArL8UgjN5T981DPcclbsyG5wZa6
   fK8XbIAW3ct7uOiqCTTmYF28aynKVa+oJa3hXszwpCg6ChP/rEYTeXweZ
   w==;
X-CSE-ConnectionGUID: SpoDNUlRRLSAdMv3d42tlw==
X-CSE-MsgGUID: cJ+2Pnz7RFe5LfAP4g76kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6004761"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6004761"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:51:13 -0800
X-CSE-ConnectionGUID: DoZas0FpR6Gw5Bgsqi/CjA==
X-CSE-MsgGUID: fYaChweHRL+YTVmYxszxAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16168646"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 13:51:08 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.142])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id E481A332B5;
	Fri, 11 Dec 2026 21:51:05 +0000 (GMT)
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
Subject: [PATCH net-next v8 01/15] iavf: keep RSS config across resets
Date: Fri, 11 Dec 2026 22:46:09 +0100
Message-ID: <20261211215053.87951-2-przemyslaw.kitszel@intel.com>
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

The RSS key and the LUT set by the user are overwritten with the
defaults on every reset. Keep both. The LUT is replaced only when it
uses queues the VF no longer has, or when it can't be resized to a new
LUT size. ethtool_rxfh_indir_lost() needs rtnl, so it is called from
iavf_finish_config().

PF may report a different RSS key or LUT size after a reset (ice will,
once its VF RSS LUT can be changed via devlink). Reallocate both then,
keep the key unless its size changed, and fold or unfold the LUT set by
the user with ethtool_rxfh_indir_resize(). When PF gives the VF fewer
queue pairs than it has in use (PF has lowered its limit on reset),
reinit queues and MSI-X with that count.

Keep the RSS buffers on reinit after iavf_disable_vf(), they leaked.

Zero adapter->vf_res on a failed VF resources message, as
iavf_disable_vf() does, instead of freeing it, ethtool ops use it while
init retries with the netdev registered. Skip the rest of the
VIRTCHNL_OP_GET_VF_RESOURCES reply handling when
iavf_parse_vf_resource_msg() fails. It schedules a reset that redoes it,
except when the reply has no LAN VSI.

Reset aq_wait_count on PF replies during init, and when init starts
over after the PF stopped responding. It was never reset, so once it
reached IAVF_AQ_MAX_ERR, the first wait for a PF reply sent init back to
__IAVF_COMM_FAILED.

Most of these issues are old and affect every PF, but are rarely hit.
The rest of this series makes them common: the VF is reset on each
change of its RSS LUT via devlink, and on init, after iavf asks the PF
for more queues and waits for them in __IAVF_INIT_FAILED. Hence fix
them first.

Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v8:
 * defer RSS LUT lost notifications until the LUT is initialized
 * queue RSS_AQ reconfiguration while another virtchnl operation runs
 * reject ethtool RSS updates before PF resources are available
 * reset aq_wait_count on replies during init, so retries count
   consecutive failures
 * commit message: don't claim support for a PF that stops offering
   VIRTCHNL_VF_OFFLOAD_RSS_PF (me)

v7:
 * new patch, split out of "iavf: use new opcodes to request more than
   16 queues", as it applies to every PF (Jakub)
 * keep the RSS key and the LUT set by the user across resets, and fold
   or unfold the LUT with ethtool_rxfh_indir_resize() when the LUT size
   changes, instead of filling both with the defaults; when the LUT
   can't be kept, call ethtool_rxfh_indir_lost() from
   iavf_finish_config(), under rtnl (Jakub)
 * keep the RSS buffers on reinit after iavf_disable_vf(), they leaked
   (me)
---
 drivers/net/ethernet/intel/iavf/iavf.h        |   1 +
 .../net/ethernet/intel/iavf/iavf_ethtool.c    |  11 +-
 drivers/net/ethernet/intel/iavf/iavf_main.c   | 145 ++++++++++++++++--
 .../net/ethernet/intel/iavf/iavf_virtchnl.c   |   5 +-
 4 files changed, 142 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/intel/iavf/iavf.h b/drivers/net/ethernet/intel/iavf/iavf.h
index 8c45536fd502..d174202bcd79 100644
--- a/drivers/net/ethernet/intel/iavf/iavf.h
+++ b/drivers/net/ethernet/intel/iavf/iavf.h
@@ -294,6 +294,7 @@ struct iavf_adapter {
 #define IAVF_FLAG_SETUP_NETDEV_FEATURES		BIT(18)
 #define IAVF_FLAG_REINIT_MSIX_NEEDED		BIT(20)
 #define IAVF_FLAG_FDIR_ENABLED			BIT(21)
+#define IAVF_FLAG_RSS_LUT_LOST			BIT(22)
 /* duplicates for common code */
 #define IAVF_FLAG_DCB_ENABLED			0
 	/* flags for admin queue service task */
diff --git a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
index d81b2d6a68ac..888ea006c850 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
@@ -1809,16 +1809,22 @@ static int iavf_get_rxfh(struct net_device *netdev,
  * @rxfh: pointer to param struct (indir, key, hfunc)
  * @extack: extended ACK from the Netlink message
  *
- * Return: 0 on success, -EOPNOTSUPP if the hash function is not supported,
- * -EINVAL if the table specifies an invalid queue id.
+ * Return: 0 on success, -EBUSY while the VF has no resources from PF,
+ * -EOPNOTSUPP if the hash function is not supported, -EINVAL if the table
+ * specifies an invalid queue id.
  */
 static int iavf_set_rxfh(struct net_device *netdev,
 			 struct ethtool_rxfh_param *rxfh,
 			 struct netlink_ext_ack *extack)
 {
 	struct iavf_adapter *adapter = netdev_priv(netdev);
 	u16 i;
 
+	/* zeroed vf_res would make iavf_config_rss() write VF registers */
+	if (adapter->state < __IAVF_DOWN ||
+	    adapter->flags & IAVF_FLAG_PF_COMMS_FAILED)
+		return -EBUSY;
+
 	/* Only support toeplitz hash function */
 	if (rxfh->hfunc != ETH_RSS_HASH_NO_CHANGE &&
 	    rxfh->hfunc != ETH_RSS_HASH_TOP)
@@ -1847,6 +1853,7 @@ static int iavf_set_rxfh(struct net_device *netdev,
 		/* Each 32 bits pointed by 'indir' is stored with a lut entry */
 		for (i = 0; i < adapter->rss_lut_size; i++)
 			adapter->rss_lut[i] = (u8)(rxfh->indir[i]);
+		adapter->flags &= ~IAVF_FLAG_RSS_LUT_LOST;
 	}
 
 	return iavf_config_rss(adapter);
diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea8525b3..945b596b5690 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -1769,16 +1769,67 @@ int iavf_config_rss(struct iavf_adapter *adapter)
 	}
 }
 
+static bool iavf_rss_lut_is_user(struct iavf_adapter *adapter)
+{
+	return netif_is_rxfh_configured(adapter->netdev) &&
+	       !(adapter->flags & IAVF_FLAG_RSS_LUT_LOST);
+}
+
+static void iavf_rss_lut_lost(struct iavf_adapter *adapter)
+{
+	adapter->flags |= IAVF_FLAG_RSS_LUT_LOST;
+	iavf_schedule_finish_config(adapter);
+}
+
+static int iavf_rss_lut_resize(struct iavf_adapter *adapter, u8 *lut, u16 size)
+{
+	struct net_device *netdev = adapter->netdev;
+	int old_size = adapter->rss_lut_size;
+	u32 *indir;
+
+	if (!iavf_rss_lut_is_user(adapter))
+		return 0;
+
+	indir = kmalloc_objs(*indir, max(old_size, size));
+	if (!indir)
+		return -ENOMEM;
+
+	for (int i = 0; i < old_size; i++)
+		indir[i] = adapter->rss_lut[i];
+	if (ethtool_rxfh_indir_can_resize(netdev, indir, old_size, size)) {
+		ethtool_rxfh_indir_resize(netdev, indir, old_size, size);
+		for (int i = 0; i < size; i++)
+			lut[i] = indir[i];
+	} else {
+		iavf_rss_lut_lost(adapter);
+	}
+
+	kfree(indir);
+	return 0;
+}
+
 /**
  * iavf_fill_rss_lut - Fill the lut with default values
  * @adapter: board private structure
+ *
+ * Keep the lut set by the user, unless it uses a queue out of range.
  **/
 static void iavf_fill_rss_lut(struct iavf_adapter *adapter)
 {
-	u16 i;
+	int max = adapter->num_active_queues;
 
-	for (i = 0; i < adapter->rss_lut_size; i++)
-		adapter->rss_lut[i] = i % adapter->num_active_queues;
+	if (iavf_rss_lut_is_user(adapter)) {
+		int max_q = 0;
+
+		for (int i = 0; i < adapter->rss_lut_size; i++)
+			max_q = max(max_q, adapter->rss_lut[i]);
+		if (max_q < max)
+			return;
+		iavf_rss_lut_lost(adapter);
+	}
+
+	for (int i = 0; i < adapter->rss_lut_size; i++)
+		adapter->rss_lut[i] = i % max;
 }
 
 /**
@@ -1805,7 +1856,6 @@ static int iavf_init_rss(struct iavf_adapter *adapter)
 	}
 
 	iavf_fill_rss_lut(adapter);
-	netdev_rss_key_fill((void *)adapter->rss_key, adapter->rss_key_size);
 
 	return iavf_config_rss(adapter);
 }
@@ -2014,6 +2064,14 @@ static void iavf_finish_config(struct work_struct *work)
 	rtnl_lock();
 	netdev_lock(adapter->netdev);
 
+	/* On init, report it after iavf_init_config_adapter() sets the LUT. */
+	if ((adapter->flags & IAVF_FLAG_RSS_LUT_LOST) &&
+	    adapter->state >= __IAVF_DOWN) {
+		adapter->flags &= ~IAVF_FLAG_RSS_LUT_LOST;
+		if (netif_is_rxfh_configured(adapter->netdev))
+			ethtool_rxfh_indir_lost(adapter->netdev);
+	}
+
 	if ((adapter->flags & IAVF_FLAG_SETUP_NETDEV_FEATURES) &&
 	    adapter->netdev->reg_state == NETREG_REGISTERED &&
 	    !test_bit(__IAVF_IN_REMOVE_TASK, &adapter->crit_section)) {
@@ -2459,16 +2517,19 @@ static void iavf_init_version_check(struct iavf_adapter *adapter)
 int iavf_parse_vf_resource_msg(struct iavf_adapter *adapter)
 {
 	int i, num_req_queues = adapter->num_req_queues;
+	struct virtchnl_vsi_resource *vsi_res = NULL;
 	struct iavf_vsi *vsi = &adapter->vsi;
+	u32 key_size, lut_size;
 
 	for (i = 0; i < adapter->vf_res->num_vsis; i++) {
 		if (adapter->vf_res->vsi_res[i].vsi_type == VIRTCHNL_VSI_SRIOV)
-			adapter->vsi_res = &adapter->vf_res->vsi_res[i];
+			vsi_res = &adapter->vf_res->vsi_res[i];
 	}
-	if (!adapter->vsi_res) {
+	if (!vsi_res) {
 		dev_err(&adapter->pdev->dev, "No LAN VSI found\n");
 		return -ENODEV;
 	}
+	adapter->vsi_res = vsi_res;
 
 	if (num_req_queues &&
 	    num_req_queues > adapter->vsi_res->num_queue_pairs) {
@@ -2486,19 +2547,64 @@ int iavf_parse_vf_resource_msg(struct iavf_adapter *adapter)
 
 		return -EAGAIN;
 	}
+	/* PF could cut our queues on reset, e.g. when RSS LUT got smaller */
+	if (adapter->state != __IAVF_INIT_GET_RESOURCES &&
+	    adapter->num_active_queues > adapter->vsi_res->num_queue_pairs) {
+		adapter->flags |= IAVF_FLAG_REINIT_MSIX_NEEDED;
+		adapter->num_req_queues = adapter->vsi_res->num_queue_pairs;
+		iavf_schedule_reset(adapter, IAVF_FLAG_RESET_NEEDED);
+
+		return -EAGAIN;
+	}
 	adapter->num_req_queues = 0;
 	adapter->vsi.id = adapter->vsi_res->vsi_id;
 
 	adapter->vsi.back = adapter;
 	adapter->vsi.base_vector = 1;
 	vsi->netdev = adapter->netdev;
 	vsi->qs_handle = adapter->vsi_res->qset_handle;
 	if (adapter->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_RSS_PF) {
-		adapter->rss_key_size = adapter->vf_res->rss_key_size;
-		adapter->rss_lut_size = adapter->vf_res->rss_lut_size;
+		key_size = adapter->vf_res->rss_key_size;
+		lut_size = adapter->vf_res->rss_lut_size;
+	} else {
+		key_size = IAVF_HKEY_ARRAY_SIZE;
+		lut_size = IAVF_HLUT_ARRAY_SIZE;
+	}
+
+	if ((adapter->rss_key && adapter->rss_key_size != key_size) ||
+	    (adapter->rss_lut && adapter->rss_lut_size != lut_size)) {
+		u8 *rss_key, *rss_lut;
+
+		rss_key = kzalloc(key_size, GFP_KERNEL);
+		rss_lut = kzalloc(lut_size, GFP_KERNEL);
+		if (!rss_lut || !rss_key ||
+		    iavf_rss_lut_resize(adapter, rss_lut, lut_size)) {
+			kfree(rss_key);
+			kfree(rss_lut);
+			/* old buffers and sizes are kept, retry via reset */
+			iavf_schedule_reset(adapter, IAVF_FLAG_RESET_NEEDED);
+			return -ENOMEM;
+		}
+
+		if (adapter->rss_key_size == key_size)
+			memcpy(rss_key, adapter->rss_key, key_size);
+		else
+			netdev_rss_key_fill(rss_key, key_size);
+
+		kfree(adapter->rss_key);
+		kfree(adapter->rss_lut);
+		adapter->rss_key = rss_key;
+		adapter->rss_lut = rss_lut;
+		adapter->rss_key_size = key_size;
+		adapter->rss_lut_size = lut_size;
+		/* no queues yet on init, iavf_init_config_adapter() sets RSS */
+		if (RSS_AQ(adapter))
+			adapter->aq_required |= IAVF_FLAG_AQ_CONFIGURE_RSS;
+		else if (adapter->state != __IAVF_INIT_GET_RESOURCES)
+			iavf_init_rss(adapter);
 	} else {
-		adapter->rss_key_size = IAVF_HKEY_ARRAY_SIZE;
-		adapter->rss_lut_size = IAVF_HLUT_ARRAY_SIZE;
+		adapter->rss_key_size = key_size;
+		adapter->rss_lut_size = lut_size;
 	}
 
 	return 0;
@@ -2563,8 +2669,8 @@ static void iavf_init_get_resources(struct iavf_adapter *adapter)
 	return;
 
 err_alloc:
-	kfree(adapter->vf_res);
-	adapter->vf_res = NULL;
+	/* keep it allocated, ethtool ops may run on reinit */
+	memset(adapter->vf_res, 0, IAVF_VIRTCHNL_VF_RESOURCE_SIZE);
 err:
 	iavf_change_state(adapter, __IAVF_INIT_FAILED);
 }
@@ -2862,11 +2968,15 @@ static void iavf_init_config_adapter(struct iavf_adapter *adapter)
 	iavf_misc_irq_enable(adapter);
 	wake_up(&adapter->down_waitqueue);
 
-	adapter->rss_key = kzalloc(adapter->rss_key_size, GFP_KERNEL);
-	adapter->rss_lut = kzalloc(adapter->rss_lut_size, GFP_KERNEL);
-	if (!adapter->rss_key || !adapter->rss_lut) {
-		err = -ENOMEM;
-		goto err_mem;
+	/* kept on reinit after iavf_disable_vf() */
+	if (!adapter->rss_lut) {
+		adapter->rss_key = kzalloc(adapter->rss_key_size, GFP_KERNEL);
+		adapter->rss_lut = kzalloc(adapter->rss_lut_size, GFP_KERNEL);
+		if (!adapter->rss_key || !adapter->rss_lut) {
+			err = -ENOMEM;
+			goto err_mem;
+		}
+		netdev_rss_key_fill(adapter->rss_key, adapter->rss_key_size);
 	}
 	if (RSS_AQ(adapter))
 		adapter->aq_required |= IAVF_FLAG_AQ_CONFIGURE_RSS;
@@ -2967,6 +3077,7 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
 			 */
 			iavf_change_state(adapter, __IAVF_STARTUP);
 			adapter->flags &= ~IAVF_FLAG_PF_COMMS_FAILED;
+			adapter->aq_wait_count = 0;
 		}
 		adapter->aq_required = 0;
 		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
index e6b7e8f82c7c..503ec64aa564 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
@@ -2364,6 +2364,8 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
 		}
 		return;
 	}
+	if (adapter->state <= __IAVF_INIT_FAILED)
+		adapter->aq_wait_count = 0;
 	if (v_retval) {
 		switch (v_opcode) {
 		case VIRTCHNL_OP_ADD_VLAN:
@@ -2622,7 +2624,8 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
 
 		iavf_activate_fdir_filters(adapter);
 
-		iavf_parse_vf_resource_msg(adapter);
+		if (iavf_parse_vf_resource_msg(adapter))
+			break;
 
 		/* negotiated VIRTCHNL_VF_OFFLOAD_VLAN_V2, so wait for the
 		 * response to VIRTCHNL_OP_GET_OFFLOAD_VLAN_V2_CAPS to finish
-- 
2.51.1

