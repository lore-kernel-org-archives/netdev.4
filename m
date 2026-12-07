Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631887;
	b=2wjUnz8o21WE/a6cFwx2+qXf2XMX/L2KC5rpHVo1Px0d+gBMQJLCXPtP2mec2j3biwXf
	 eZ+IWpzcK+eVjHPRqzfb/X0D7QYNCBykZKYFFxhzyBq0rKm/WSBDmrORZYknkuSGR9hIR
	 qWBJQS95J2K/63L8miCE2K6USydhh5jCsUj1j4SwKbfHy4dZDFIoAjCWarnD5hz0aKiSq
	 txtT2F8sly2xjrMh7l/kLMUdGmuoop1raNh0tY9thYCDcdP82or/OFP7mJUOp8Xsti4tm
	 wcezhZUCQd9QAjTGQio+AwI9QAT8nZvbf7OeNZAmrXIbpYZKIDUroVQhE3bnWwzOolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tngfP7hYcjE9clKnO0JYHK1oThyk098RcjRXnFJs1Oc=;
	b=tgVER3YgwytjIV1KDF48uFbCbgUpUjixrFiWgKL68rcmWx7hYpRviMciWjIOBK86YcEs
	 zQ44nbY3Jh/J3At9UTE6HxY+dwG4gmByM6az0BFUQh+HbO37w1YXcj/jxfLwF2MOKP9uR
	 2jV1ePsxvWlF1TbbFKM+EnF5a4kdoWzsgOXlZAaYBzgH913HioMCxqEfD3pqyYZn1hwtQ
	 1G1Hw+8cR+OIQBdDTLhSbc0RL98wDCowmEOKOcbVCAMBE21EMlRV4mjaiN+cxxNjbqzT3
	 /HcXaekmhQHdjpoRS7epvkgWVlFVXATIN6DQvwGJUU7eqQEnw2+6solIl30HBk586Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cwrtSUsc;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725B4606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cwrtSUsc
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bO47okHfcd31pRkJdfofqvQkC9fQkOyBiYT86Q/ZUFY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796631884; v=1; x=1797236684;
 b=cwrtSUsc3QhlOx4GnBM1D/ElpIgCoedkozv5ozo/Xf5KJgOInOcGWJe0VYQLetY76ocwsEbh
 pgpC55yCWLsqw4UWNES5cAshdQiozstKjlegf7FHJZt6vbcjEX0LPVEqAtp5fyPWY76lrJk+oCb
 jwm0rsx4vVLKU9R4BrwSh1VQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 47a47220498babb6;
	Mon, 07 Dec 2026 08:24:44 +0000
X-Mizu-Trace-ID: 47a47220498babb6
X-Migadu-Flow: FLOW_OUT
From: Chenguang Zhao <chenguang.zhao@linux.dev>
To: kuba@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org
Cc: netdev@vger.kernel.org,
	Chenguang Zhao <zhaochenguang@kylinos.cn>
Subject: [PATCH net-next v2] netdevsim: add debugfs knobs to fail net-shaper ops
Date: Mon,  7 Dec 2026 16:23:49 +0800
Message-Id: <20261207082349.1017115-1-chenguang.zhao@linux.dev>
X-Mailer: git-send-email 2.25.1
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

From: Chenguang Zhao <zhaochenguang@kylinos.cn>

The netdevsim shaper ops always succeed, so the core never sees a
driver failure on this device. Add per-PF debugfs bools that make
set, delete and group return -EINVAL, and cover them in
drivers/net/shaper.py.

fail_shaper_set and fail_shaper_group exercise rollback. On failure
the core drops the tentative insert and the published hierarchy stays
as it was. The group() issued while deleting a node takes this path
too.

fail_shaper_del stops in __net_shaper_delete(), which returns the
error before erasing the shaper. A failed queue or netdev delete
therefore leaves that shaper in place. A node delete has already
reparented its leaves by then, so the leaves move and the node stays.

Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
---
v2:
  - reword the commit message: set and group hit rollback, delete does
    not; a node delete has already reparented its leaves when the
    driver's delete fails

  - cover the three knobs from drivers/net/shaper.py

    # python3 -u shaper.py \
    -t driver_set_failure_preserves_hierarchy \
    -t driver_group_failure_preserves_hierarchy \
    -t driver_queue_delete_failure_keeps_shaper \
    -t driver_node_delete_failure_keeps_node

    # Interface: eni28261np1, driver: netdevsim
    TAP version 13
    1..4
    ok 1 shaper.driver_set_failure_preserves_hierarchy
    ok 2 shaper.driver_group_failure_preserves_hierarchy
    ok 3 shaper.driver_queue_delete_failure_keeps_shaper
    ok 4 shaper.driver_node_delete_failure_keeps_node
    # Totals: pass:4 fail:0 xfail:0 xpass:0 skip:0 error:0

    driver_set_failure_preserves_hierarchy: set queue 0 to bw-max 10000.
    With fail_shaper_set on, updating it to 20000 and creating queue 1 both
    fail, and a dump matches the hierarchy from before the knob was enabled.
    Once the knob is cleared, queue 0 can be updated to 30000 and then
    deleted.
    
    driver_group_failure_preserves_hierarchy: group queue 0 under a new node
    with bw-max 10000. With fail_shaper_group on, adding queue 1 to that node
    and creating another node for queue 2 both fail, leaving the original
    node and queue 0 unchanged. Once the knob is cleared, queue 1 can be
    added to the original node. Queue 2 is still absent, and the original
    node's rate is still 10000.
    
    driver_queue_delete_failure_keeps_shaper: set queue 0 to bw-max 10000.
    With fail_shaper_del on, deleting it fails and the shaper remains. Once
    the knob is cleared, the delete succeeds.
    
    driver_node_delete_failure_keeps_node: group queue 0 under a node. With
    fail_shaper_del on, deleting the node fails. Queue 0's parent is already
    netdev, and the node itself is still there. Once the knob is cleared,
    deleting the node and then queue 0 brings the hierarchy back to where
    the test started.

v1: https://lore.kernel.org/netdev/20261201022735.3588142-1-chenguang.zhao@linux.dev/ 

base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5

 drivers/net/netdevsim/netdev.c                |  54 +++-
 drivers/net/netdevsim/netdevsim.h             |   4 +
 tools/testing/selftests/drivers/net/shaper.py | 294 +++++++++++++++++-
 3 files changed, 348 insertions(+), 4 deletions(-)

diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
index 0372a9bd63bb..fce044a455be 100644
--- a/drivers/net/netdevsim/netdev.c
+++ b/drivers/net/netdevsim/netdev.c
@@ -608,18 +608,48 @@ static int nsim_vlan_rx_kill_vid(struct net_device *dev, __be16 proto, u16 vid)
 	return 0;
 }
 
+static struct netdevsim *nsim_shaper_get(struct net_shaper_binding *binding)
+{
+	if (binding->type != NET_SHAPER_BINDING_TYPE_NETDEV)
+		return NULL;
+
+	return netdev_priv(binding->netdev);
+}
+
+static int nsim_shaper_inject_failure(bool fail, struct netlink_ext_ack *extack)
+{
+	if (!fail)
+		return 0;
+
+	NL_SET_ERR_MSG_MOD(extack, "User setup the operation to fail for testing purposes");
+
+	return -EINVAL;
+}
+
 static int nsim_shaper_set(struct net_shaper_binding *binding,
 			   const struct net_shaper *shaper,
 			   struct netlink_ext_ack *extack)
 {
-	return 0;
+	struct netdevsim *ns;
+
+	ns = nsim_shaper_get(binding);
+	if (!ns)
+		return 0;
+
+	return nsim_shaper_inject_failure(ns->fail_shaper_set, extack);
 }
 
 static int nsim_shaper_del(struct net_shaper_binding *binding,
 			   const struct net_shaper_handle *handle,
 			   struct netlink_ext_ack *extack)
 {
-	return 0;
+	struct netdevsim *ns;
+
+	ns = nsim_shaper_get(binding);
+	if (!ns)
+		return 0;
+
+	return nsim_shaper_inject_failure(ns->fail_shaper_del, extack);
 }
 
 static int nsim_shaper_group(struct net_shaper_binding *binding,
@@ -628,7 +658,13 @@ static int nsim_shaper_group(struct net_shaper_binding *binding,
 			     const struct net_shaper *root,
 			     struct netlink_ext_ack *extack)
 {
-	return 0;
+	struct netdevsim *ns;
+
+	ns = nsim_shaper_get(binding);
+	if (!ns)
+		return 0;
+
+	return nsim_shaper_inject_failure(ns->fail_shaper_group, extack);
 }
 
 static void nsim_shaper_cap(struct net_shaper_binding *binding,
@@ -1193,6 +1229,15 @@ struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
 					 &nsim_qreset_fops);
 	ns->vlan_dfs = debugfs_create_file("vlan", 0400, nsim_dev_port->ddir,
 					   ns, &nsim_vlan_fops);
+	if (nsim_dev_port_is_pf(nsim_dev_port)) {
+		debugfs_create_bool("fail_shaper_set", 0600, nsim_dev_port->ddir,
+				    &ns->fail_shaper_set);
+		debugfs_create_bool("fail_shaper_del", 0600, nsim_dev_port->ddir,
+				    &ns->fail_shaper_del);
+		debugfs_create_bool("fail_shaper_group", 0600,
+				    nsim_dev_port->ddir,
+				    &ns->fail_shaper_group);
+	}
 	return ns;
 
 err_free_netdev:
@@ -1207,6 +1252,9 @@ void nsim_destroy(struct netdevsim *ns)
 	struct netdevsim *peer;
 	u16 vid;
 
+	debugfs_lookup_and_remove("fail_shaper_set", ns->nsim_dev_port->ddir);
+	debugfs_lookup_and_remove("fail_shaper_del", ns->nsim_dev_port->ddir);
+	debugfs_lookup_and_remove("fail_shaper_group", ns->nsim_dev_port->ddir);
 	debugfs_remove(ns->vlan_dfs);
 	debugfs_remove(ns->qr_dfs);
 	debugfs_remove(ns->pp_dfs);
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index 2aa7ea924396..937d56998332 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -163,6 +163,10 @@ struct netdevsim {
 
 	struct notifier_block nb;
 	struct netdev_net_notifier nn;
+
+	bool fail_shaper_set;
+	bool fail_shaper_del;
+	bool fail_shaper_group;
 };
 
 struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
diff --git a/tools/testing/selftests/drivers/net/shaper.py b/tools/testing/selftests/drivers/net/shaper.py
index a53316726f69..ac5ee9e3783d 100755
--- a/tools/testing/selftests/drivers/net/shaper.py
+++ b/tools/testing/selftests/drivers/net/shaper.py
@@ -4,9 +4,10 @@
 
 import errno
 import glob
+import os
 
 from lib.py import ksft_run, ksft_exit
-from lib.py import ksft_eq, ksft_true, ksft_raises, KsftSkipEx
+from lib.py import ksft_eq, ksft_in, ksft_true, ksft_raises, KsftSkipEx
 from lib.py import EthtoolFamily, NetshaperFamily
 from lib.py import NetDrvEnv
 from lib.py import NlError
@@ -50,6 +51,66 @@ def _require_caps(cfg, nl_shaper, scope, caps, msg) -> None:
     if not set(caps).issubset(supported):
         raise KsftSkipEx(msg)
 
+def _nsim_shaper_fail_knob(cfg, name):
+    """Return the per-PF netdevsim debugfs knob path, or None.
+
+    PF debugfs directories are keyed by port index. devlink reports that
+    index as phys_port_name p<index + 1>.
+    """
+    dev_path = f"/sys/class/net/{cfg.ifname}/device"
+    port_path = f"/sys/class/net/{cfg.ifname}/phys_port_name"
+    if not os.path.exists(dev_path) or not os.path.exists(port_path):
+        return None
+
+    busname = os.path.basename(os.path.realpath(dev_path))
+    if not busname.startswith("netdevsim"):
+        return None
+
+    with open(port_path, encoding="utf-8") as portf:
+        phys = portf.read().strip()
+    if len(phys) < 2 or phys[0] != "p" or not phys[1:].isdigit():
+        return None
+
+    port_index = int(phys[1:]) - 1
+    knob = (f"/sys/kernel/debug/netdevsim/{busname}/ports/"
+            f"{port_index}/{name}")
+    if not os.path.exists(knob):
+        return None
+    return knob
+
+def _require_shaper_fail_knob(cfg, name):
+    """Skip unless this netdevsim PF exposes the fault-injection knob."""
+    knob = _nsim_shaper_fail_knob(cfg, name)
+    if knob is None:
+        raise KsftSkipEx(f"{name} debugfs knob not available")
+    return knob
+
+def _write_shaper_fail_knob(path, enabled) -> None:
+    with open(path, "w", encoding="utf-8") as knobf:
+        knobf.write("1\n" if enabled else "0\n")
+
+def _arm_shaper_fail(path):
+    """Enable a fault knob. Restoration is deferred ahead of shaper cleanup.
+
+    defer() runs last-in first-out, so arm the knob only after the shaper
+    deletes have been deferred. The knob is then cleared before those
+    deletes run.
+    """
+    _write_shaper_fail_knob(path, True)
+    defer(_write_shaper_fail_knob, path, False)
+
+def _check_shaper_inject_error(cm) -> None:
+    """The failure must be the netdevsim knob, not an earlier core reject."""
+    if cm.exception is None:
+        return
+
+    ksft_eq(cm.exception.error, errno.EINVAL)
+    extack = cm.exception.nl_msg.extack or {}
+    ksft_in("operation to fail", extack.get("msg", ""))
+
+def _dump_shapers(cfg, nl_shaper):
+    return nl_shaper.get({'ifindex': cfg.ifindex}, dump=True)
+
 def get_shapers(cfg, nl_shaper) -> None:
     try:
         shapers = nl_shaper.get({'ifindex': cfg.ifindex}, dump=True)
@@ -1338,6 +1399,233 @@ def dup_leaves(cfg, nl_shaper) -> None:
         return
     ksft_eq(cm.exception.error, errno.EINVAL)
 
+def driver_set_failure_preserves_hierarchy(cfg, nl_shaper) -> None:
+    """A driver set failure leaves the hierarchy unchanged.
+
+    net_shaper_nl_set_doit() calls net_shaper_rollback() when ops->set
+    fails, so neither an update nor a new queue shaper is published.
+    """
+    _require_queues(cfg, 2)
+    _require_caps(cfg, nl_shaper, 'queue',
+                  ['support-bw-max', 'support-metric-bps'],
+                  "device does not support queue scope bw_max with bps metric")
+    knob = _require_shaper_fail_knob(cfg, "fail_shaper_set")
+
+    baseline = _dump_shapers(cfg, nl_shaper)
+    nl_shaper.set({'ifindex': cfg.ifindex,
+                   'handle': {'scope': 'queue', 'id': 0},
+                   'metric': 'bps',
+                   'bw-max': 10000})
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'queue', 'id': 0})
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'queue', 'id': 1})
+    installed = _dump_shapers(cfg, nl_shaper)
+
+    _arm_shaper_fail(knob)
+    with ksft_raises(NlError) as cm:
+        nl_shaper.set({'ifindex': cfg.ifindex,
+                       'handle': {'scope': 'queue', 'id': 0},
+                       'metric': 'bps',
+                       'bw-max': 20000})
+    _check_shaper_inject_error(cm)
+    ksft_eq(_dump_shapers(cfg, nl_shaper), installed)
+
+    with ksft_raises(NlError) as cm:
+        nl_shaper.set({'ifindex': cfg.ifindex,
+                       'handle': {'scope': 'queue', 'id': 1},
+                       'metric': 'bps',
+                       'bw-max': 20000})
+    _check_shaper_inject_error(cm)
+    ksft_eq(_dump_shapers(cfg, nl_shaper), installed)
+
+    # The same requests succeed once the driver stops failing them.
+    _write_shaper_fail_knob(knob, False)
+    nl_shaper.set({'ifindex': cfg.ifindex,
+                   'handle': {'scope': 'queue', 'id': 0},
+                   'metric': 'bps',
+                   'bw-max': 30000})
+    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
+                            'handle': {'scope': 'queue', 'id': 0}})
+    ksft_eq(shaper, {'ifindex': cfg.ifindex,
+                     'parent': {'scope': 'netdev'},
+                     'handle': {'scope': 'queue', 'id': 0},
+                     'metric': 'bps',
+                     'bw-max': 30000})
+
+    _delete_shaper(cfg, nl_shaper, {'scope': 'queue', 'id': 0})
+    ksft_eq(_dump_shapers(cfg, nl_shaper), baseline)
+
+def driver_group_failure_preserves_hierarchy(cfg, nl_shaper) -> None:
+    """A driver group failure leaves the hierarchy unchanged.
+
+    __net_shaper_group() rolls back when ops->group fails, both when
+    adding a leaf to an existing node and when creating a new node.
+    """
+    _require_queues(cfg, 3)
+    _require_caps(cfg, nl_shaper, 'node',
+                  ['support-bw-max', 'support-metric-bps'],
+                  "device does not support node scope shapers with bw_max and metric bps")
+    _require_caps(cfg, nl_shaper, 'queue',
+                  ['support-nesting', 'support-weight'],
+                  "device does not support nested queue scope shapers with weight")
+    knob = _require_shaper_fail_knob(cfg, "fail_shaper_group")
+
+    for qid in (0, 1, 2):
+        defer(_delete_shaper, cfg, nl_shaper, {'scope': 'queue', 'id': qid})
+
+    baseline = _dump_shapers(cfg, nl_shaper)
+    node_id = nl_shaper.group({
+                   'ifindex': cfg.ifindex,
+                   'leaves': [{'handle': {'scope': 'queue', 'id': 0},
+                               'weight': 1}],
+                   'handle': {'scope': 'node'},
+                   'metric': 'bps',
+                   'bw-max': 10000})['handle']['id']
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'node', 'id': node_id})
+    installed = _dump_shapers(cfg, nl_shaper)
+
+    _arm_shaper_fail(knob)
+    with ksft_raises(NlError) as cm:
+        nl_shaper.group({
+                   'ifindex': cfg.ifindex,
+                   'leaves': [{'handle': {'scope': 'queue', 'id': 1},
+                               'weight': 2}],
+                   'handle': {'scope': 'node', 'id': node_id}})
+    _check_shaper_inject_error(cm)
+    ksft_eq(_dump_shapers(cfg, nl_shaper), installed)
+
+    with ksft_raises(NlError) as cm:
+        nl_shaper.group({
+                   'ifindex': cfg.ifindex,
+                   'leaves': [{'handle': {'scope': 'queue', 'id': 2},
+                               'weight': 1}],
+                   'handle': {'scope': 'node'},
+                   'metric': 'bps',
+                   'bw-max': 20000})
+    _check_shaper_inject_error(cm)
+    ksft_eq(_dump_shapers(cfg, nl_shaper), installed)
+
+    # Retrying after the driver accepts group publishes only that request.
+    _write_shaper_fail_knob(knob, False)
+    nl_shaper.group({
+                   'ifindex': cfg.ifindex,
+                   'leaves': [{'handle': {'scope': 'queue', 'id': 1},
+                               'weight': 2}],
+                   'handle': {'scope': 'node', 'id': node_id}})
+    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
+                            'handle': {'scope': 'queue', 'id': 1}})
+    ksft_eq(shaper, {'ifindex': cfg.ifindex,
+                     'parent': {'scope': 'node', 'id': node_id},
+                     'handle': {'scope': 'queue', 'id': 1},
+                     'weight': 2})
+    with ksft_raises(NlError):
+        nl_shaper.get({'ifindex': cfg.ifindex,
+                       'handle': {'scope': 'queue', 'id': 2}})
+    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
+                            'handle': {'scope': 'node', 'id': node_id}})
+    ksft_eq(shaper, {'ifindex': cfg.ifindex,
+                     'handle': {'scope': 'node', 'id': node_id},
+                     'parent': {'scope': 'netdev'},
+                     'metric': 'bps',
+                     'bw-max': 10000})
+
+    for qid in (0, 1):
+        _delete_shaper(cfg, nl_shaper, {'scope': 'queue', 'id': qid})
+    _delete_shaper(cfg, nl_shaper, {'scope': 'node', 'id': node_id})
+    ksft_eq(_dump_shapers(cfg, nl_shaper), baseline)
+
+def driver_queue_delete_failure_keeps_shaper(cfg, nl_shaper) -> None:
+    """A driver queue-delete failure returns the error and keeps the shaper.
+
+    __net_shaper_delete() returns ops->delete's error before erasing the
+    shaper. There is no net_shaper_rollback() on this path.
+    """
+    _require_queues(cfg, 1)
+    _require_caps(cfg, nl_shaper, 'queue',
+                  ['support-bw-max', 'support-metric-bps'],
+                  "device does not support queue scope bw_max with bps metric")
+    knob = _require_shaper_fail_knob(cfg, "fail_shaper_del")
+
+    baseline = _dump_shapers(cfg, nl_shaper)
+    nl_shaper.set({'ifindex': cfg.ifindex,
+                   'handle': {'scope': 'queue', 'id': 0},
+                   'metric': 'bps',
+                   'bw-max': 10000})
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'queue', 'id': 0})
+    installed = _dump_shapers(cfg, nl_shaper)
+
+    _arm_shaper_fail(knob)
+    with ksft_raises(NlError) as cm:
+        nl_shaper.delete({'ifindex': cfg.ifindex,
+                          'handle': {'scope': 'queue', 'id': 0}})
+    _check_shaper_inject_error(cm)
+    ksft_eq(_dump_shapers(cfg, nl_shaper), installed)
+
+    _write_shaper_fail_knob(knob, False)
+    nl_shaper.delete({'ifindex': cfg.ifindex,
+                      'handle': {'scope': 'queue', 'id': 0}})
+    ksft_eq(_dump_shapers(cfg, nl_shaper), baseline)
+
+def driver_node_delete_failure_keeps_node(cfg, nl_shaper) -> None:
+    r"""A driver node-delete failure keeps the node after its leaves move.
+
+        netdev                 netdev
+          |                    /    \
+          N      del N fails  Q      N
+          |
+          Q
+
+    net_shaper_nl_delete_doit() runs net_shaper_pre_del_node() before
+    ops->delete. That reparent is already committed when the driver
+    delete fails, and __net_shaper_delete() does not roll it back.
+    """
+    _require_queues(cfg, 1)
+    _require_caps(cfg, nl_shaper, 'node',
+                  ['support-bw-max', 'support-metric-bps'],
+                  "device does not support node scope shapers with bw_max and metric bps")
+    _require_caps(cfg, nl_shaper, 'queue',
+                  ['support-nesting', 'support-weight'],
+                  "device does not support nested queue scope shapers with weight")
+    knob = _require_shaper_fail_knob(cfg, "fail_shaper_del")
+
+    baseline = _dump_shapers(cfg, nl_shaper)
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'queue', 'id': 0})
+    node_id = nl_shaper.group({
+                   'ifindex': cfg.ifindex,
+                   'leaves': [{'handle': {'scope': 'queue', 'id': 0},
+                               'weight': 1}],
+                   'handle': {'scope': 'node'},
+                   'metric': 'bps',
+                   'bw-max': 10000})['handle']['id']
+    defer(_delete_shaper, cfg, nl_shaper, {'scope': 'node', 'id': node_id})
+
+    _arm_shaper_fail(knob)
+    with ksft_raises(NlError) as cm:
+        nl_shaper.delete({'ifindex': cfg.ifindex,
+                          'handle': {'scope': 'node', 'id': node_id}})
+    _check_shaper_inject_error(cm)
+
+    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
+                            'handle': {'scope': 'queue', 'id': 0}})
+    ksft_eq(shaper, {'ifindex': cfg.ifindex,
+                     'parent': {'scope': 'netdev'},
+                     'handle': {'scope': 'queue', 'id': 0},
+                     'weight': 1})
+    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
+                            'handle': {'scope': 'node', 'id': node_id}})
+    ksft_eq(shaper, {'ifindex': cfg.ifindex,
+                     'handle': {'scope': 'node', 'id': node_id},
+                     'parent': {'scope': 'netdev'},
+                     'metric': 'bps',
+                     'bw-max': 10000})
+
+    # Clearing the knob lets a retry remove the node the failed delete left.
+    _write_shaper_fail_knob(knob, False)
+    nl_shaper.delete({'ifindex': cfg.ifindex,
+                      'handle': {'scope': 'node', 'id': node_id}})
+    nl_shaper.delete({'ifindex': cfg.ifindex,
+                      'handle': {'scope': 'queue', 'id': 0}})
+    ksft_eq(_dump_shapers(cfg, nl_shaper), baseline)
+
 def main() -> None:
     with NetDrvEnv(__file__, queue_count=4) as cfg:
         cfg.queues = False
@@ -1363,6 +1651,10 @@ def main() -> None:
                   move_queue_between_nodes,
                   reject_reparenting,
                   dup_leaves,
+                  driver_set_failure_preserves_hierarchy,
+                  driver_group_failure_preserves_hierarchy,
+                  driver_queue_delete_failure_keeps_shaper,
+                  driver_node_delete_failure_keeps_node,
                   queue_update],
                  args=(cfg, NetshaperFamily()))
     ksft_exit()
-- 
2.25.1

