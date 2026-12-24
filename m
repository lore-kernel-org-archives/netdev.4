Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116788;
	b=fdspbo8hGHN4R/C9EMe9fJqsgzEShgZSReRxaN+n08+TsmTCP6zq40eSZdD9xnQuBF7n
	 RwR7Xm/0UOsdevHNgmKAs9N1zqbZvS1w6kD3VVmcYHM6YWwpuKpnBoZ0e7QJNEI1nejIH
	 N9Gcy2ijKjSkBLPWByaE0LB187p/MLO6igltXm716KYz8/nvUiuXtHrifWiGI8Hx4t26v
	 ihdJG0trWR7HRl7m6T5tdumimPQHNxgKIiaF6hvEF7xZZxmwkQePv1+UT0REB7HsTuptn
	 US2DYnVYycffSGSFw8NVcSnzPjXXZR3E05UGKr0DCyv1fOSAmOum5bdTUqUJwJ+g8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yr5p3rbqfIoHLMDM6XYozDfUwmVE2GBVbyV0V3pUeqE=;
	b=1MeDcU+znLv6gmiQhlJqkV9+hFBZaf3x9R7KZN6Hd9Ig83rwwCwEhmCCHEwwnpnjFtCd
	 +OwXJWgoqnKrq2KMqwnqvCIGbGq8RPtAKPgptcoZSNQL4USBJndPsbP8H870WeSSNCnD5
	 ws/XmIfIov4UndVkEC/Ww3f9KCShNVFPmjnU0ACk7JoTIwiAEhmnBVHu7PZKP+gZpwiwB
	 BN59H2bxeDspB6OmvCH5mObFAMJacDMZtdauPavpi4+3kaNAhuBPkqLDbzIo7pJXFbYde
	 6uViOMRAHCmTqur9tvtL2WSnkyO8jDV14hqntBQ26DTf8oJhc3xNAisSZoQMjYxaT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frzr1rU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7759F606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frzr1rU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BB81F000DC;
	Thu, 24 Dec 2026 12:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116788;
	bh=Yr5p3rbqfIoHLMDM6XYozDfUwmVE2GBVbyV0V3pUeqE=;
	h=From:To:Cc:Subject:Date;
	b=frzr1rU+NYqRRvvzdDHU8pBKIGxuc5zwKxBFVATbLTqNJ5n2zNNejEQq1k5RZz2Tx
	 LPYroBJOD9mJQ0YkAf3FpfjSX02s381bZWI4W2q4W3RwlQClq+0jLbHl0JstqJXRJa
	 F1lZMiCozx509+kCyS0REFBnaLaKIZdR7TEUAQAX+2iZUxaBBBE5dXm7tFtG5Q0CWL
	 HrR1bSjdDSrIWUqpXhOfarcSBezi7QW0WOKSFeJs8WNEtJPs0cRyweJgz/YsM1gT+8
	 OLlHEgLC/mPbGsaFH+6e/lyovDkKA0r1CcXHN9xc4NRGzus6OD1Z8HZlfrvKgw9W57
	 o9meFwSiTUuqQ==
From: Sasha Levin <sashal@kernel.org>
To: Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hariprasad Kelam <hkelam@marvell.com>,
	Suman Ghosh <sumang@marvell.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] octeontx2-af: npc: Fix lock order in the MCAM read and write handlers
Date: Thu, 24 Dec 2026 07:53:05 -0500
Message-ID: <20261224125305.3896364-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

rvu_detach_rsrcs() takes mcam->lock with rvu->rsrc_lock held, and so does
attach on cn20k. The two base steer rule handlers, and through
npc_fixup_vf_rule() the two MCAM write handlers, call nix_get_nixlf() and
so take rsrc_lock with mcam->lock held. A VF that reads its base rule, or
a PF that writes a rule with the default action for one of its VFs, can
deadlock the AF while a function is detached or reset.

Take rsrc_lock before mcam->lock in the four handlers and hold it until
the NIX LF is no longer used, so that the LF cannot move to another
function in between. rvu_mbox_handler_npc_mcam_alloc_and_write_entry()
takes it before the allocation, so that a detach of the requester cannot
run between the allocation and the write.

The flow code keeps writing its entries without rsrc_lock. With the new
flow_rule argument npc_fixup_vf_rule() does no LF lookup for them.

Found with slockdep, a static lock-order checker. Lockdep confirmed the
inversion for each of the four handlers in an x86_64 VM, with test-only
code in rvu_af that runs them on a stand-in AF without RVU hardware, and
then rvu_npc_clear_ucast_entry() under rsrc_lock in place of
rvu_detach_rsrcs(). With the fix lockdep is silent, and three 10 minute
runs against a loop of such detaches pass:
- the four handlers, the cn20k one only up to its LF lookup
- the other three together with flow installs, with a sleep of at least
  100 us added after the LF lookup and a second holder of rsrc_lock
- the cn20k read handler and the two write handlers with is_cn20k()
  forced on, where the detach also frees the default rules; the test sets
  two fields of the allocation request for cn20k that
  rvu_mbox_handler_npc_mcam_alloc_and_write_entry() leaves unset
All three deadlock without the fix. Not tested on RVU hardware or with
selftests.

Fixes: bb91f7547f79 ("octeontx2-af: NPC: Clear Unicast rule on nixlf detach")
Fixes: 4e527f1e5c15 ("octeontx2-af: npc: cn20k: Add new mailboxes for CN20K silicon")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- cover the two MCAM write handlers, which had the same inversion
- hold rsrc_lock from the LF lookup to its use; v1 looked up the LF
  before taking mcam->lock, which let the LF change owner in between
- new subject

v1: https://lore.kernel.org/all/20261218164823.3544575-1-sashal@kernel.org/

Not changed here, all older and for separate patches:
- npc_mcam_enable_flows() and npc_install_flow() use a flow rule while
  they do not hold mcam->lock, so a reset of its owner can free it
- a reset frees the MCAM entries of a function without rsrc_lock before
  it detaches the LF, so
  rvu_mbox_handler_npc_mcam_alloc_and_write_entry() can still write an
  entry that was just freed
- rvu_mbox_handler_npc_read_default_rule() looks up the LF before it
  takes mcam->lock
- the cn20k read handler returns 0 when the function has an LF but no
  default rule
- rvu_mbox_handler_npc_mcam_alloc_and_write_entry() does not set kw_type
  and virt in its allocation request, which the cn20k allocator reads

 .../ethernet/marvell/octeontx2/af/cn20k/npc.c | 17 +++--
 .../net/ethernet/marvell/octeontx2/af/rvu.c   | 25 +++++--
 .../net/ethernet/marvell/octeontx2/af/rvu.h   |  8 ++-
 .../ethernet/marvell/octeontx2/af/rvu_nix.c   | 16 ++++-
 .../ethernet/marvell/octeontx2/af/rvu_npc.c   | 67 +++++++++++++------
 .../marvell/octeontx2/af/rvu_npc_fs.c         | 10 ++-
 6 files changed, 96 insertions(+), 47 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
index 6cd17ab68ee69..b92c0aa24ff5b 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
@@ -1529,33 +1529,32 @@ int rvu_mbox_handler_npc_cn20k_read_base_steer_rule(struct rvu *rvu,
 	}
 
 	/* Find the pkt steering rule installed by PF to this VF */
+	mutex_lock(&rvu->rsrc_lock);
 	mutex_lock(&mcam->lock);
 	for (index = 0; index < mcam->bmap_entries; index++) {
 		if (mcam->entry2target_pffunc[index] == pcifunc)
 			goto read_entry;
 	}
 
-	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
-	if (rc < 0) {
-		mutex_unlock(&mcam->lock);
-		goto out;
-	}
+	rc = __nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
+	if (rc < 0)
+		goto unlock;
 
 	rl_type = rvu_npc_get_base_steer_rule_type(rvu, pcifunc);
 
 	/* Read the default ucast entry if there is no pkt steering rule */
 	index = npc_get_nixlf_mcam_index(mcam, pcifunc, nixlf, rl_type);
-	if (index < 0) {
-		mutex_unlock(&mcam->lock);
-		goto out;
-	}
+	if (index < 0)
+		goto unlock;
 
 read_entry:
 	/* Read the mcam entry */
 	rc = npc_cn20k_read_mcam_entry(rvu, blkaddr, index,
 				       &rsp->entry, &intf,
 				       &enable, &hw_prio);
+unlock:
 	mutex_unlock(&mcam->lock);
+	mutex_unlock(&rvu->rsrc_lock);
 out:
 	return rc;
 }
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
index 777111caa8e37..cb82ef2ec0e47 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
@@ -222,26 +222,37 @@ void rvu_free_bitmap(struct rsrc_bmap *rsrc)
 	kfree(rsrc->bmap);
 }
 
-/* Get block LF's HW index from a PF_FUNC's block slot number */
-int rvu_get_lf(struct rvu *rvu, struct rvu_block *block, u16 pcifunc, u16 slot)
+/* Get block LF's HW index from a PF_FUNC's block slot number.
+ * The caller holds rsrc_lock for as long as it uses the index.
+ */
+int __rvu_get_lf(struct rvu *rvu, struct rvu_block *block, u16 pcifunc,
+		 u16 slot)
 {
 	u16 match = 0;
 	int lf;
 
-	mutex_lock(&rvu->rsrc_lock);
+	lockdep_assert_held(&rvu->rsrc_lock);
+
 	for (lf = 0; lf < block->lf.max; lf++) {
 		if (block->fn_map[lf] == pcifunc) {
-			if (slot == match) {
-				mutex_unlock(&rvu->rsrc_lock);
+			if (slot == match)
 				return lf;
-			}
 			match++;
 		}
 	}
-	mutex_unlock(&rvu->rsrc_lock);
 	return -ENODEV;
 }
 
+int rvu_get_lf(struct rvu *rvu, struct rvu_block *block, u16 pcifunc, u16 slot)
+{
+	int lf;
+
+	mutex_lock(&rvu->rsrc_lock);
+	lf = __rvu_get_lf(rvu, block, pcifunc, slot);
+	mutex_unlock(&rvu->rsrc_lock);
+	return lf;
+}
+
 /* Convert BLOCK_TYPE_E to a BLOCK_ADDR_E.
  * Some silicon variants of OcteonTX2 supports
  * multiple blocks of same type.
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
index a6183674c35f0..92c07ad0ee880 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
@@ -589,7 +589,8 @@ struct rvu {
 	struct rvu_hwinfo       *hw;
 	struct rvu_pfvf		*pf;
 	struct rvu_pfvf		*hwvf;
-	struct mutex		rsrc_lock; /* Serialize resource alloc/free */
+	/* Serialize resource alloc/free, taken before mcam.lock */
+	struct mutex		rsrc_lock;
 	struct mutex		alias_lock; /* Serialize bar2 alias access */
 	int			vfs; /* Number of VFs attached to RVU */
 	u16			vf_devid; /* VF devices id */
@@ -916,6 +917,8 @@ void rvu_get_pf_numvfs(struct rvu *rvu, int pf, int *numvfs, int *hwvf);
 bool is_block_implemented(struct rvu_hwinfo *hw, int blkaddr);
 bool is_pf_func_valid(struct rvu *rvu, u16 pcifunc);
 bool is_pffunc_map_valid(struct rvu *rvu, u16 pcifunc, int blktype);
+int __rvu_get_lf(struct rvu *rvu, struct rvu_block *block, u16 pcifunc,
+		 u16 slot);
 int rvu_get_lf(struct rvu *rvu, struct rvu_block *block, u16 pcifunc, u16 slot);
 int rvu_lf_reset(struct rvu *rvu, struct rvu_block *block, int lf);
 int rvu_get_blkaddr(struct rvu *rvu, int blktype, u16 pcifunc);
@@ -1015,6 +1018,7 @@ int rvu_nix_reserve_mark_format(struct rvu *rvu, struct nix_hw *nix_hw,
 void rvu_nix_freemem(struct rvu *rvu);
 int rvu_get_nixlf_count(struct rvu *rvu);
 void rvu_nix_lf_teardown(struct rvu *rvu, u16 pcifunc, int blkaddr, int npalf);
+int __nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr);
 int nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr);
 int nix_update_mce_list(struct rvu *rvu, u16 pcifunc,
 			struct nix_mce_list *mce_list,
@@ -1097,6 +1101,8 @@ int rvu_npc_get_tx_nibble_cfg(struct rvu *rvu, u64 nibble_ena);
 int npc_flow_steering_init(struct rvu *rvu, int blkaddr);
 const char *npc_get_field_name(u8 hdr);
 int npc_get_bank(struct npc_mcam *mcam, int index);
+int npc_mcam_write_entry(struct rvu *rvu, struct npc_mcam_write_entry_req *req,
+			 bool flow_rule);
 void npc_mcam_enable_flows(struct rvu *rvu, u16 target);
 void npc_mcam_disable_flows(struct rvu *rvu, u16 target);
 void npc_enable_mcam_entry(struct rvu *rvu, struct npc_mcam *mcam,
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 6a5643d5fc3a6..04409828ae592 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -131,17 +131,19 @@ int rvu_get_nixlf_count(struct rvu *rvu)
 	return max;
 }
 
-int nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr)
+int __nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr)
 {
 	struct rvu_pfvf *pfvf = rvu_get_pfvf(rvu, pcifunc);
 	struct rvu_hwinfo *hw = rvu->hw;
 	int blkaddr;
 
+	lockdep_assert_held(&rvu->rsrc_lock);
+
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NIX, pcifunc);
 	if (!pfvf->nixlf || blkaddr < 0)
 		return NIX_AF_ERR_AF_LF_INVALID;
 
-	*nixlf = rvu_get_lf(rvu, &hw->block[blkaddr], pcifunc, 0);
+	*nixlf = __rvu_get_lf(rvu, &hw->block[blkaddr], pcifunc, 0);
 	if (*nixlf < 0)
 		return NIX_AF_ERR_AF_LF_INVALID;
 
@@ -151,6 +153,16 @@ int nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr)
 	return 0;
 }
 
+int nix_get_nixlf(struct rvu *rvu, u16 pcifunc, int *nixlf, int *nix_blkaddr)
+{
+	int rc;
+
+	mutex_lock(&rvu->rsrc_lock);
+	rc = __nix_get_nixlf(rvu, pcifunc, nixlf, nix_blkaddr);
+	mutex_unlock(&rvu->rsrc_lock);
+	return rc;
+}
+
 int nix_get_struct_ptrs(struct rvu *rvu, u16 pcifunc,
 			struct nix_hw **nix_hw, int *blkaddr)
 {
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
index 7fadd0e1329cb..696cc0a848d14 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
@@ -444,7 +444,7 @@ static u64 npc_get_default_entry_action(struct rvu *rvu, struct npc_mcam *mcam,
 	u64 reg;
 
 	/* get ucast entry rule entry index */
-	if (nix_get_nixlf(rvu, pf_func, &nixlf, NULL)) {
+	if (__nix_get_nixlf(rvu, pf_func, &nixlf, NULL)) {
 		dev_err(rvu->dev, "%s: nixlf not attached to pcifunc:0x%x\n",
 			__func__, pf_func);
 		/* Action 0 is drop */
@@ -475,7 +475,7 @@ static u64 npc_get_default_entry_action(struct rvu *rvu, struct npc_mcam *mcam,
 
 static void npc_fixup_vf_rule(struct rvu *rvu, struct npc_mcam *mcam,
 			      int blkaddr, int index, struct mcam_entry *entry,
-			      bool *enable)
+			      bool *enable, bool flow_rule)
 {
 	struct rvu_npc_mcam_rule *rule;
 	u16 owner, target_func;
@@ -500,6 +500,8 @@ static void npc_fixup_vf_rule(struct rvu *rvu, struct npc_mcam *mcam,
 		*enable = false;
 
 	/* fix up not needed for the rules added by user(ntuple filters) */
+	if (flow_rule)
+		return;
 	list_for_each_entry(rule, &mcam->mcam_rules, list) {
 		if (rule->entry == index)
 			return;
@@ -518,7 +520,8 @@ static void npc_fixup_vf_rule(struct rvu *rvu, struct npc_mcam *mcam,
 
 static void npc_config_mcam_entry(struct rvu *rvu, struct npc_mcam *mcam,
 				  int blkaddr, int index, u8 intf,
-				  struct mcam_entry *entry, bool enable)
+				  struct mcam_entry *entry, bool enable,
+				  bool flow_rule)
 {
 	int bank = npc_get_bank(mcam, index);
 	int kw = 0, actbank, actindex;
@@ -576,7 +579,8 @@ static void npc_config_mcam_entry(struct rvu *rvu, struct npc_mcam *mcam,
 
 	/* PF installing VF rule */
 	if (is_npc_intf_rx(intf) && actindex < mcam->bmap_entries)
-		npc_fixup_vf_rule(rvu, mcam, blkaddr, actindex, entry, &enable);
+		npc_fixup_vf_rule(rvu, mcam, blkaddr, actindex, entry, &enable,
+				  flow_rule);
 
 	/* Set 'action' */
 	rvu_write64(rvu, blkaddr,
@@ -3559,9 +3563,9 @@ int rvu_mbox_handler_npc_mcam_read_entry(struct rvu *rvu,
 	return rc;
 }
 
-int rvu_mbox_handler_npc_mcam_write_entry(struct rvu *rvu,
-					  struct npc_mcam_write_entry_req *req,
-					  struct msg_rsp *rsp)
+/* The caller holds rsrc_lock or sets flow_rule to skip the LF lookup */
+int npc_mcam_write_entry(struct rvu *rvu, struct npc_mcam_write_entry_req *req,
+			 bool flow_rule)
 {
 	struct rvu_pfvf *pfvf = rvu_get_pfvf(rvu, req->hdr.pcifunc);
 	struct npc_mcam *mcam = &rvu->hw->mcam;
@@ -3602,7 +3606,7 @@ int rvu_mbox_handler_npc_mcam_write_entry(struct rvu *rvu,
 		nix_intf = req->intf;
 
 	npc_config_mcam_entry(rvu, mcam, blkaddr, req->entry, nix_intf,
-			      &req->entry_data, req->enable_entry);
+			      &req->entry_data, req->enable_entry, flow_rule);
 
 	if (req->set_cntr)
 		npc_map_mcam_entry_and_cntr(rvu, mcam, blkaddr,
@@ -3614,6 +3618,18 @@ int rvu_mbox_handler_npc_mcam_write_entry(struct rvu *rvu,
 	return rc;
 }
 
+int rvu_mbox_handler_npc_mcam_write_entry(struct rvu *rvu,
+					  struct npc_mcam_write_entry_req *req,
+					  struct msg_rsp *rsp)
+{
+	int rc;
+
+	mutex_lock(&rvu->rsrc_lock);
+	rc = npc_mcam_write_entry(rvu, req, false);
+	mutex_unlock(&rvu->rsrc_lock);
+	return rc;
+}
+
 int rvu_mbox_handler_npc_mcam_ena_entry(struct rvu *rvu,
 					struct npc_mcam_ena_dis_entry_req *req,
 					struct msg_rsp *rsp)
@@ -4048,6 +4064,9 @@ int rvu_mbox_handler_npc_mcam_alloc_and_write_entry(struct rvu *rvu,
 	if (!is_npc_interface_valid(rvu, req->intf))
 		return NPC_MCAM_INVALID_REQ;
 
+	/* No detach of the requester between the allocation and the write */
+	mutex_lock(&rvu->rsrc_lock);
+
 	/* Try to allocate a MCAM entry */
 	entry_req.hdr.pcifunc = req->hdr.pcifunc;
 	entry_req.contig = true;
@@ -4058,10 +4077,12 @@ int rvu_mbox_handler_npc_mcam_alloc_and_write_entry(struct rvu *rvu,
 	rc = rvu_mbox_handler_npc_mcam_alloc_entry(rvu,
 						   &entry_req, &entry_rsp);
 	if (rc)
-		return rc;
+		goto unlock;
 
-	if (!entry_rsp.count)
-		return NPC_MCAM_ALLOC_FAILED;
+	if (!entry_rsp.count) {
+		rc = NPC_MCAM_ALLOC_FAILED;
+		goto unlock;
+	}
 
 	entry = entry_rsp.entry;
 
@@ -4080,7 +4101,7 @@ int rvu_mbox_handler_npc_mcam_alloc_and_write_entry(struct rvu *rvu,
 		mcam->entry2pfvf_map[entry] = NPC_MCAM_INVALID_MAP;
 		npc_mcam_clear_bit(mcam, entry);
 		mutex_unlock(&mcam->lock);
-		return rc;
+		goto unlock;
 	}
 
 	cntr = cntr_rsp.cntr;
@@ -4094,7 +4115,7 @@ int rvu_mbox_handler_npc_mcam_alloc_and_write_entry(struct rvu *rvu,
 		nix_intf = pfvf->nix_rx_intf;
 
 	npc_config_mcam_entry(rvu, mcam, blkaddr, entry, nix_intf,
-			      &req->entry_data, req->enable_entry);
+			      &req->entry_data, req->enable_entry, false);
 
 	if (req->alloc_cntr)
 		npc_map_mcam_entry_and_cntr(rvu, mcam, blkaddr, entry, cntr);
@@ -4102,8 +4123,10 @@ int rvu_mbox_handler_npc_mcam_alloc_and_write_entry(struct rvu *rvu,
 
 	rsp->entry = entry;
 	rsp->cntr = cntr;
-
-	return 0;
+	rc = 0;
+unlock:
+	mutex_unlock(&rvu->rsrc_lock);
+	return rc;
 }
 
 #define GET_KEX_CFG(intf) \
@@ -4353,31 +4376,31 @@ int rvu_mbox_handler_npc_read_base_steer_rule(struct rvu *rvu,
 	}
 
 	/* Find the pkt steering rule installed by PF to this VF */
+	mutex_lock(&rvu->rsrc_lock);
 	mutex_lock(&mcam->lock);
 	for (index = 0; index < mcam->bmap_entries; index++) {
 		if (mcam->entry2target_pffunc[index] == pcifunc)
 			goto read_entry;
 	}
 
-	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
-	if (rc < 0) {
-		mutex_unlock(&mcam->lock);
-		goto out;
-	}
+	rc = __nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
+	if (rc < 0)
+		goto unlock;
 	/* Read the default ucast entry if there is no pkt steering rule */
 	index = npc_get_nixlf_mcam_index(mcam, pcifunc, nixlf,
 					 NIXLF_UCAST_ENTRY);
 	if (index < 0) {
-		mutex_unlock(&mcam->lock);
 		rc = NIX_AF_ERR_AF_LF_INVALID;
-		goto out;
+		goto unlock;
 	}
 
 read_entry:
 	/* Read the mcam entry */
 	npc_read_mcam_entry(rvu, mcam, blkaddr, index, &rsp->entry, &intf,
 			    &enable);
+unlock:
 	mutex_unlock(&mcam->lock);
+	mutex_unlock(&rvu->rsrc_lock);
 out:
 	return rc;
 }
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
index 948a30c8fe008..30bf66b4038b1 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
@@ -1528,7 +1528,7 @@ static int npc_install_flow(struct rvu *rvu, int blkaddr, u16 target,
 			rvu_mcam_remove_counter_from_rule(rvu, owner, rule);
 
 		/* AF owns the default rules so change the owner just to relax
-		 * the checks in rvu_mbox_handler_npc_mcam_write_entry
+		 * the checks in npc_mcam_write_entry
 		 */
 		if (req->default_rule)
 			write_req.hdr.pcifunc = 0;
@@ -1615,8 +1615,7 @@ static int npc_install_flow(struct rvu *rvu, int blkaddr, u16 target,
 								  &cn20k_wreq,
 								  &write_rsp);
 	else
-		err = rvu_mbox_handler_npc_mcam_write_entry(rvu, &write_req,
-							    &write_rsp);
+		err = npc_mcam_write_entry(rvu, &write_req, true);
 
 	if (err) {
 		rvu_mcam_remove_counter_from_rule(rvu, owner, rule);
@@ -2028,8 +2027,7 @@ static int npc_update_dmac_value(struct rvu *rvu, int npcblkaddr,
 		write_req.hdr.pcifunc = rule->owner;
 		write_req.entry = rule->entry;
 		write_req.intf = pfvf->nix_rx_intf;
-		err = rvu_mbox_handler_npc_mcam_write_entry(rvu, &write_req,
-							    &rsp);
+		err = npc_mcam_write_entry(rvu, &write_req, true);
 	}
 	mutex_lock(&mcam->lock);
 
@@ -2221,7 +2219,7 @@ int npc_install_mcam_drop_rule(struct rvu *rvu, int mcam_idx, u16 *counter_idx,
 	req.cntr = cntr_rsp.cntr;
 	req.entry = mcam_idx;
 
-	err = rvu_mbox_handler_npc_mcam_write_entry(rvu, &req, &rsp);
+	err = npc_mcam_write_entry(rvu, &req, true);
 	if (err) {
 		dev_err(rvu->dev,
 			"%s: Installation of single drop on non hit rule at %d failed\n",
-- 
2.53.0

