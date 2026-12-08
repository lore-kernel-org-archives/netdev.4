Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717370;
	b=r+rIdBxYczRaXp4u/47lGiZfI+FhQuxlMVWGJq4Psm5O76l74GD2gFPxlhS1oyg4FYaW
	 k/jrhC5jBQOotwO6qO4XgTs81LehebL8iKBlR3tbuCqrRTuKoiedq/GuPJG+EWpxwhLqk
	 /zeNno1oimx4adr3GVo6woJ7rHFqSwnkhXYxnrYDbPWT2oV96GHKyXLpHq8W7QYPvCv/Y
	 JUsBZy71tmXwNJe1urywGJEmW6V6h+tb/fx1JtTWmDVV9xWKkDgEFA/Xz+e2Z4hz5AxPi
	 YWzCHT7+JZUulem0wikNKkOP7+6A1v96/2F6cBm5+n30TOk/nFGpTNnv7yy1qURk12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f8UcsMxMY1fYOzCW8CrqRaWPsT75TUy5fgKazjwSers=;
	b=izwUheNmtzWzZqVGe7MDvC9iJhHgDGumQ2MOiTvFuZ11UkA7SSvp1Fw5DSV0YAVMZSB6
	 Ld0WBPqjalCrKN7S4XDmQwIO1jmHOgESF2txTnXXv8bY0qeGVETbpsFvARvCZI2qbC1yM
	 ALUj+JDWwoOFbWc988GAXYTSP6dNrtb9n4n8kDCkGzgr7nJh67uOt8KCgznVR79c+TA+2
	 Ibxt2SyyTluL6gOu1BVO6hs2kyx0O7srRGhtZXwX/6FTApubcy6DguH8Rb/UssMKMMWLN
	 0zxrAgaZVP7ZPTeRK5seprmiZB1wRRot0mV0Momqven2yTSND11V/IZfFMFXNuRU6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h95myxKZ;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D3606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h95myxKZ
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 438A43F608
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796717368;
	bh=f8UcsMxMY1fYOzCW8CrqRaWPsT75TUy5fgKazjwSers=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=h95myxKZ0+OnihDAaYfyF+zm0I3AgZ4gavI0qYJ7gyFjfRBf6bdF6l64jNJLfYYw9
	 /kjT50OyK8BNWGw/Ewp8AEBear5lIHdj08p69z0g/OoPIe3TVom+dzr4KmpUE6S10w
	 p2OoqOMrdQjrudYUkJxw/B+Fpd0rouBjMkVyR1iOoXwRMFbUWl9rwOtc4eE3eQFJoE
	 2jj1085kyqQ6Lc118Eo0QIHP1blaoPUq8bnNWq1rr8tXinjDSMuJQIuoEEO+zxVe8q
	 Fd6M58zOgG2X/cwlRryGGiruRnDIYlupHfkEyN9PXUW+zzdbIDVwF+/T3CEjVHwtwh
	 ywzJLrgWpx1tSSby/tW6IpaKI73iCyW40OCnenHwf6DQhu5kAzYW1pF7IMrrrtLEQw
	 /mWP8L0ofRCL4ekePVlrai6cyCqfctWu0nRccD3EfIf/JbQptvaE6I6RL0Y36jyISD
	 HUTHdtMA92RoLRE48oDCC0amj+KHGsq/cT2b5fxlvsIywY2YhFPh1Ir2P4qVCYfBUO
	 JEDBBy0ccdmTSgE0C5JedKLI3peNEHNcN87qklUTK6U4aeEQhO/7fYGj0ztIuWQoF5
	 6KygATIz52GIwImM+0HA6CGi8qRufDwS+8yJB5HqOXyS7nC7X4ZnckTfU6wcL5QXJT
	 VhPta8dejBFK+3i4l802jtf4=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso3821462a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:09:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717367; x=1797322167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f8UcsMxMY1fYOzCW8CrqRaWPsT75TUy5fgKazjwSers=;
        b=AyThAaFcYmEESF3iESbKzqbi4dqRlRttJ1eikM7P7g7QeWT3qB3ykgVtj/SVZ3P/JP
         phg7TQ9HgoBMaadmS32+b0Gucft9i0Rogdt5ZRD1u36SihONST92gzYbC4D28rmOoRNc
         InTFSRCRKylNBZv+ToV7m2MNpcSGe4VrYWJVw7l7qnY4Rm0TTSu11NL0dP7rhrmMPGPz
         crWHBwziJ/4904FzEtIi6Wo8JTyU9ilODmsOrRw25lMFqRteRJ30itIg6PyUKNBlEziH
         nXFZmApuv6Cq74f5euQr0QkR8yd4apz4Mrhr5dZjOlpvU9DUA8z7B7BCgULTad9pgjgT
         LVkQ==
X-Forwarded-Encrypted: i=1; AL+hErF3pThaJvkamtrJpVQiwDTKL0GsHBi3Y7GYk5GQQr0qRoNNJAF2zhwu69Perc3PDTEKNmr2+RY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhZklA3n7WysQxNnsXzKnjJ1GAaTKb/O95WD6s20TskXGOBYsH
	dYsI7CFzmNlqI0iVEk7cMDuN6YxuXdZrxcVa68HLhbQwM0xQp96qSaEj8sQZ8jJ209MpECoaL7V
	LFvgbfw8Px8lUf11T7DMhgn0EJHtLyECEaiztJA5kezq0NyXPw+Kz6h4pfd+YF0xMuoFk+vfTmQ
	==
X-Gm-Gg: AZFdTZcF23WvydmcNTib2Mg2Fl1KHo0h+pYCQbcSLZXIMnf21kaxnQEVER6cZfodICK
	oekj6rKySJmhPdihO0fYoHsIsTImTLYoxXu9q9abasMDqE95hv91xEwnl7CHehPkGaa9vb8LDlN
	Oh9z0RfXMD2YIoJ7Ov7vTERGOHy4i5JzbeBfAzXQwohHWnWQgJM7XYJwEG8Spmirunr6Ditetdr
	ZpBVE0sDo//zusJFYChtudQnlov8cXxsGvo0Acgu2r0DrFVzQhQ9iqANKWGytuLopHnid4SC922
	7zBgva84R3A6kpMpWEnYvEG47422gT5nn79kjLr3LmaEpu1YZmbPR7dIjI9WNO6IIQ7ek1Y19Nb
	l5gFFviJze3yMP/8omnuRqgtYw8bNCsKGPkgKf+5vymEARRzPSyX9hV6gj731mMBsDdsAcrihY1
	vQB5kMG/9YU1PN+yrO0icwqrQghqkjmbU+UAPSj3b+PYAOW6MjYU4urBIFAdkhTRQtM8Dr9t4qu
	bLyUhXSUMBMZOAyjVxk13TE6biPXJe0nmdsrnXv3iZGX1HF+fCVak9skix42PBcN6LDeSEWNK4I
	sI/d1wve0IhXwg==
X-Received: by 2002:a17:90b:2507:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b5e061cd1dmr8516185a91.13.1796717366638;
        Tue, 08 Dec 2026 00:09:26 -0800 (PST)
X-Received: by 2002:a17:90b:2507:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b5e061cd1dmr8516172a91.13.1796717366168;
        Tue, 08 Dec 2026 00:09:26 -0800 (PST)
Received: from u-ThinkPad-X1-Extreme-Gen-4i ([103.155.100.6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd61220sm3128623a91.17.2026.12.08.00.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:09:25 -0800 (PST)
From: Aaron Ma <aaron.ma@canonical.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Henry Tieman <henry.w.tieman@intel.com>,
	Qi Zhang <qi.z.zhang@intel.com>,
	Beilei Xing <beilei.xing@intel.com>,
	Yahui Cao <yahui.cao@intel.com>,
	Jeff Guo <jia.guo@intel.com>,
	Simei Su <simei.su@intel.com>,
	intel-wired-lan@lists.osuosl.org
Subject: [PATCH net v4 2/2] ice: clear Flow Director entries before reset cleanup
Date: Tue,  8 Dec 2026 16:09:08 +0800
Message-ID: <20261208080908.109246-2-aaron.ma@canonical.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208080908.109246-1-aaron.ma@canonical.com>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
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

PF and VF Flow Director profiles keep handles to flow entries freed by
ice_clear_hw_tbls() during reset. If PF rebuild fails during system
resume before replay replaces them, driver unload dereferences a freed
entry:

  KASAN: maybe wild-memory-access in range [0xdead000000000108-...]
  RIP: ice_flow_rem_entry+0xaf/0x170 [ice]
  ice_fdir_erase_flow_from_hw+0x1ee/0x420 [ice]

VF Flow Director profiles are never replayed across reset, so any reset
with VF Flow Director rules installed also dereferences freed entries in
ice_reset_all_vfs() -> ice_vf_fdir_exit() after ice_clear_hw_tbls(). In
addition, ice_fdir_replay_flows() uses hw_prof without checking
ice_flow_add_prof().

Free VF Flow Director profiles under vf->cfg_lock and invalidate PF flow
handles and profile IDs before ice_clear_hw_tbls(). Serialize PF Flow
Director updates, reset cleanup, and replay with hw->fdir_fltr_lock
across the service task lifetime, and fail PF rebuild if
ice_fdir_replay_flows() fails while keeping prof->fdir_seg[] intact and
marking ICE_NEEDS_RESTART.

Fixes: 148beb612031 ("ice: Initialize Flow Director resources")
Fixes: 1f7ea1cd6a37 ("ice: Enable FDIR Configure for AVF")
Fixes: 83af00395190b ("ice: Restore filters following reset")
Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
---
v3 -> v4:
- Return the error from ice_fdir_replay_flows() on ice_flow_add_prof() or
  ice_flow_add_entry() failure and fail PF rebuild while keeping
  prof->fdir_seg[] intact.
- Narrow ice_vsi_manage_fdir() kernel-doc return description to match
  the implementation (-EBUSY when reset is in progress).
- Expand the commit message for the VF reset UAF trigger and add Fixes:
  tags for AVF FDIR and reset filter replay.

v2 -> v3:
- Free VF Flow Director profiles under vf->cfg_lock before
  ice_clear_hw_tbls().
- Invalidate full prof->entry_h and prof->prof_id, and check
  ice_flow_add_prof() in ice_fdir_replay_flows().
- Hold hw->fdir_fltr_lock across PF Flow Director init, updates, reset
  cleanup, and replay, and tie its lifetime to ice_init_dev() and
  ice_deinit_dev().
- Drop Przemek's Reviewed-by due to substantial changes.

v1 -> v2:
- Acquire hw->fdir_fltr_lock in ice_fdir_clear_flow_handles() to
  synchronize with concurrent ethtool filter add/del.
 drivers/net/ethernet/intel/ice/ice.h          |   5 +-
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 119 +++++++++++++-----
 drivers/net/ethernet/intel/ice/ice_main.c     |  39 ++++--
 drivers/net/ethernet/intel/ice/virt/fdir.c    |  16 ++-
 drivers/net/ethernet/intel/ice/virt/fdir.h    |   2 +
 5 files changed, 132 insertions(+), 49 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 543edda74c124..55f60efacb678 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1023,7 +1023,7 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi);
 int
 ice_fdir_write_fltr(struct ice_pf *pf, struct ice_ntuple_fltr *input, bool add,
 		    bool is_tun);
-void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena);
+int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena);
 int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_get_ethtool_fdir_entry(struct ice_hw *hw, struct ethtool_rxnfc *cmd);
@@ -1032,7 +1032,8 @@ ice_get_fdir_fltr_ids(struct ice_hw *hw, struct ethtool_rxnfc *cmd,
 		      u32 *rule_locs);
 void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx);
 void ice_fdir_release_flows(struct ice_hw *hw);
-void ice_fdir_replay_flows(struct ice_hw *hw);
+void ice_fdir_clear_flow_handles(struct ice_hw *hw);
+int ice_fdir_replay_flows(struct ice_hw *hw);
 void ice_fdir_replay_fltrs(struct ice_pf *pf);
 int ice_fdir_create_dflt_rules(struct ice_pf *pf);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 8805f0efe9773..a2071b21d0a85 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -286,8 +286,9 @@ void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx)
 {
 	int status, flow;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	if (!hw->fdir_prof)
-		return;
+		goto release_lock;
 
 	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
 		struct ice_fd_hw_prof *prof = hw->fdir_prof[flow];
@@ -322,6 +323,8 @@ void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx)
 		}
 		prof->cnt--;
 	}
+release_lock:
+	mutex_unlock(&hw->fdir_fltr_lock);
 }
 
 /**
@@ -416,10 +419,31 @@ void ice_fdir_release_flows(struct ice_hw *hw)
 }
 
 /**
- * ice_fdir_replay_flows - replay HW Flow Director filter info
+ * ice_fdir_clear_flow_handles - clear handles freed during reset
  * @hw: pointer to HW instance
  */
-void ice_fdir_replay_flows(struct ice_hw *hw)
+void ice_fdir_clear_flow_handles(struct ice_hw *hw)
+{
+	int flow;
+
+	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
+		struct ice_fd_hw_prof *prof = hw->fdir_prof[flow];
+
+		if (!prof)
+			continue;
+
+		memset(prof->entry_h, 0, sizeof(prof->entry_h));
+		memset(prof->prof_id, 0xff, sizeof(prof->prof_id));
+	}
+}
+
+/**
+ * ice_fdir_replay_flows - replay HW Flow Director filter info
+ * @hw: pointer to HW instance
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ice_fdir_replay_flows(struct ice_hw *hw)
 {
 	int flow;
 
@@ -431,16 +455,25 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
 		for (tun = 0; tun < ICE_FD_HW_SEG_MAX; tun++) {
 			struct ice_flow_prof *hw_prof;
 			struct ice_fd_hw_prof *prof;
-			int j;
+			int err, j;
 
 			prof = hw->fdir_prof[flow];
-			ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
-					  prof->fdir_seg[tun], TNL_SEG_CNT(tun),
-					  false, &hw_prof);
+			if (!prof->fdir_seg[tun])
+				continue;
+
+			err = ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
+						prof->fdir_seg[tun],
+						TNL_SEG_CNT(tun), false,
+						&hw_prof);
+			if (err) {
+				dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
+					flow);
+				return err;
+			}
+			prof->prof_id[tun] = hw_prof->id;
 			for (j = 0; j < prof->cnt; j++) {
 				enum ice_flow_priority prio;
 				u64 entry_h = 0;
-				int err;
 
 				prio = ICE_FLOW_PRIO_NORMAL;
 				err = ice_flow_add_entry(hw, ICE_BLK_FD,
@@ -452,13 +485,14 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
 				if (err) {
 					dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
 						flow);
-					continue;
+					return err;
 				}
-				prof->prof_id[tun] = hw_prof->id;
 				prof->entry_h[j][tun] = entry_h;
 			}
 		}
 	}
+
+	return 0;
 }
 
 /**
@@ -1636,20 +1670,27 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
  * ice_vsi_manage_fdir - turn on/off flow director
  * @vsi: the VSI being changed
  * @ena: boolean value indicating if this is an enable or disable request
+ *
+ * Return: 0 on success, -EBUSY if reset is in progress.
  */
-void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
+int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
 {
 	struct ice_pf *pf = vsi->back;
 	struct ice_hw *hw = &pf->hw;
 	enum ice_fltr_ptype flow;
-
-	if (ena) {
-		set_bit(ICE_FLAG_FD_ENA, pf->flags);
-		ice_fdir_create_dflt_rules(pf);
-		return;
-	}
+	int ret = 0;
 
 	mutex_lock(&hw->fdir_fltr_lock);
+	if (ena) {
+		if (ice_is_reset_in_progress(pf->state)) {
+			ret = -EBUSY;
+			goto release_lock;
+		}
+		set_bit(ICE_FLAG_FD_ENA, pf->flags);
+		ice_fdir_create_dflt_rules(pf);
+		goto release_lock;
+	}
+
 	if (!test_and_clear_bit(ICE_FLAG_FD_ENA, pf->flags))
 		goto release_lock;
 
@@ -1663,6 +1704,7 @@ void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
 
 release_lock:
 	mutex_unlock(&hw->fdir_fltr_lock);
+	return ret;
 }
 
 /**
@@ -1758,13 +1800,14 @@ int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	/* Do not delete filters during reset */
 	if (ice_is_reset_in_progress(pf->state)) {
+		mutex_unlock(&hw->fdir_fltr_lock);
 		dev_err(ice_pf_to_dev(pf), "Device is resetting - deleting Flow Director filters not supported during reset\n");
 		return -EBUSY;
 	}
 
-	mutex_lock(&hw->fdir_fltr_lock);
 	val = ice_ntuple_update_list_entry(pf, NULL, fsp->location);
 	mutex_unlock(&hw->fdir_fltr_lock);
 
@@ -1986,29 +2029,36 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	/* Do not program filters during reset */
 	if (ice_is_reset_in_progress(pf->state)) {
 		dev_err(dev, "Device is resetting - adding Flow Director filters not supported during reset\n");
-		return -EBUSY;
+		ret = -EBUSY;
+		goto release_lock;
 	}
 
 	fsp = (struct ethtool_rx_flow_spec *)&cmd->fs;
 
-	if (ice_parse_rx_flow_user_data(fsp, &userdata))
-		return -EINVAL;
+	if (ice_parse_rx_flow_user_data(fsp, &userdata)) {
+		ret = -EINVAL;
+		goto release_lock;
+	}
 
-	if (fsp->flow_type & FLOW_MAC_EXT)
-		return -EINVAL;
+	if (fsp->flow_type & FLOW_MAC_EXT) {
+		ret = -EINVAL;
+		goto release_lock;
+	}
 
 	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
 	if (ret)
-		return ret;
+		goto release_lock;
 
 	max_location = ice_get_fdir_cnt_all(hw);
 	if (fsp->location >= max_location) {
 		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
 			max_location);
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto release_lock;
 	}
 
 	/* return error if not an update and no available filters */
@@ -2016,21 +2066,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!ice_fdir_find_fltr_by_idx(hw, fsp->location) &&
 	    ice_fdir_num_avail_fltr(hw, pf->vsi[vsi->idx]) < fltrs_needed) {
 		dev_err(dev, "Failed to add filter. The maximum number of flow director filters has been reached.\n");
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto release_lock;
 	}
 
 	input = devm_kzalloc_obj(dev, *input);
-	if (!input)
-		return -ENOMEM;
+	if (!input) {
+		ret = -ENOMEM;
+		goto release_lock;
+	}
 
 	ret = ice_ntuple_set_input_set(vsi, fsp, input);
 	if (ret)
 		goto free_input;
 
-	mutex_lock(&hw->fdir_fltr_lock);
 	if (ice_fdir_is_dup_fltr(hw, input)) {
 		ret = -EINVAL;
-		goto release_lock;
+		goto free_input;
 	}
 
 	if (userdata.flex_fltr) {
@@ -2046,7 +2098,7 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	/* input struct is added to the HW filter list */
 	ret = ice_ntuple_update_list_entry(pf, input, fsp->location);
 	if (ret)
-		goto release_lock;
+		goto free_input;
 
 	ret = ice_fdir_write_all_fltr(pf, input, true);
 	if (ret)
@@ -2059,11 +2111,10 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	/* update sb-filters count, specific to ring->channel */
 	ice_update_per_q_fltr(vsi, input->orig_q_index, false);
 	list_del(&input->fltr_node);
+free_input:
+	devm_kfree(dev, input);
 release_lock:
 	mutex_unlock(&hw->fdir_fltr_lock);
-free_input:
-	if (ret)
-		devm_kfree(dev, input);
 
 	return ret;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 92b0a9fdb615d..2c838cde6f3fe 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -556,8 +556,12 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 	/* Disable VFs until reset is completed */
 	mutex_lock(&pf->vfs.table_lock);
-	ice_for_each_vf(pf, bkt, vf)
+	ice_for_each_vf(pf, bkt, vf) {
+		mutex_lock(&vf->cfg_lock);
 		ice_set_vf_state_dis(vf);
+		ice_vc_fdir_free_prof_all(vf);
+		mutex_unlock(&vf->cfg_lock);
+	}
 	mutex_unlock(&pf->vfs.table_lock);
 
 	if (ice_is_eswitch_mode_switchdev(pf)) {
@@ -602,7 +606,11 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 skip:
 
 	/* clear SW filtering DB */
+	mutex_lock(&hw->fdir_fltr_lock);
+	if (hw->fdir_prof)
+		ice_fdir_clear_flow_handles(hw);
 	ice_clear_hw_tbls(hw);
+	mutex_unlock(&hw->fdir_fltr_lock);
 	/* disable the VSIs and their queues that are not already DOWN */
 	set_bit(ICE_VSI_REBUILD_PENDING, ice_get_main_vsi(pf)->state);
 	ice_pf_dis_all_vsi(pf, false);
@@ -4405,16 +4413,18 @@ static int ice_init_fdir(struct ice_pf *pf)
 		goto err_vsi_open;
 	}
 
-	mutex_init(&pf->hw.fdir_fltr_lock);
-
+	mutex_lock(&pf->hw.fdir_fltr_lock);
 	err = ice_fdir_create_dflt_rules(pf);
-	if (err)
+	if (err) {
+		ice_fdir_release_flows(&pf->hw);
 		goto err_fdir_rule;
+	}
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 
 	return 0;
 
 err_fdir_rule:
-	ice_fdir_release_flows(&pf->hw);
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 	ice_vsi_close(ctrl_vsi);
 err_vsi_open:
 	ice_vsi_release(ctrl_vsi);
@@ -4438,8 +4448,6 @@ static void ice_deinit_fdir(struct ice_pf *pf)
 		pf->vsi[pf->ctrl_vsi_idx] = NULL;
 		pf->ctrl_vsi_idx = ICE_NO_VSI;
 	}
-
-	mutex_destroy(&(&pf->hw)->fdir_fltr_lock);
 }
 
 /**
@@ -4758,6 +4766,7 @@ int ice_init_dev(struct ice_pf *pf)
 		return -EIO;
 	}
 
+	mutex_init(&pf->hw.fdir_fltr_lock);
 	ice_start_service_task(pf);
 
 	return 0;
@@ -4766,6 +4775,7 @@ int ice_init_dev(struct ice_pf *pf)
 void ice_deinit_dev(struct ice_pf *pf)
 {
 	ice_service_task_stop(pf);
+	mutex_destroy(&pf->hw.fdir_fltr_lock);
 
 	/* Service task is already stopped, so call reset directly. */
 	ice_reset(&pf->hw, ICE_RESET_PFR);
@@ -6556,7 +6566,9 @@ ice_set_features(struct net_device *netdev, netdev_features_t features)
 	if (changed & NETIF_F_NTUPLE) {
 		bool ena = !!(features & NETIF_F_NTUPLE);
 
-		ice_vsi_manage_fdir(vsi, ena);
+		ret = ice_vsi_manage_fdir(vsi, ena);
+		if (ret)
+			return ret;
 		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);
 	}
 
@@ -7862,11 +7874,16 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		}
 
 		/* replay HW Flow Director recipes */
+		mutex_lock(&hw->fdir_fltr_lock);
 		if (hw->fdir_prof)
-			ice_fdir_replay_flows(hw);
+			err = ice_fdir_replay_flows(hw);
 
 		/* replay Flow Director filters */
-		ice_fdir_replay_fltrs(pf);
+		if (!err)
+			ice_fdir_replay_fltrs(pf);
+		mutex_unlock(&hw->fdir_fltr_lock);
+		if (err)
+			goto err_vsi_rebuild;
 
 		ice_rebuild_arfs(pf);
 	}
@@ -8615,6 +8632,7 @@ static int ice_add_vsi_to_fdir(struct ice_pf *pf, struct ice_vsi *vsi)
 		return -EINVAL;
 
 	hw = &pf->hw;
+	mutex_lock(&hw->fdir_fltr_lock);
 	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
 		struct ice_fd_hw_prof *prof;
 		int tun, status;
@@ -8652,6 +8670,7 @@ static int ice_add_vsi_to_fdir(struct ice_pf *pf, struct ice_vsi *vsi)
 		dev_dbg(dev, "VSI idx %d added to fdir group %d\n", vsi->idx,
 			flow);
 	}
+	mutex_unlock(&hw->fdir_fltr_lock);
 
 	if (!added)
 		dev_dbg(dev, "VSI idx %d not added to fdir groups\n", vsi->idx);
diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index aeddb91528224..fca78c3ff2dd8 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -200,14 +200,24 @@ static void
 ice_vc_fdir_free_prof(struct ice_vf *vf, enum ice_fltr_ptype flow)
 {
 	struct ice_vf_fdir *fdir = &vf->fdir;
+	struct ice_fd_hw_prof *vf_prof;
+	struct device *dev;
+	int tun;
 
 	if (!fdir->fdir_prof)
 		return;
 
-	if (!fdir->fdir_prof[flow])
+	vf_prof = fdir->fdir_prof[flow];
+	if (!vf_prof)
 		return;
 
-	devm_kfree(ice_pf_to_dev(vf->pf), fdir->fdir_prof[flow]);
+	dev = ice_pf_to_dev(vf->pf);
+	for (tun = 0; tun < ICE_FD_HW_SEG_MAX; tun++) {
+		devm_kfree(dev, vf_prof->fdir_seg[tun]);
+		fdir->prof_entry_cnt[flow][tun] = 0;
+	}
+
+	devm_kfree(dev, vf_prof);
 	fdir->fdir_prof[flow] = NULL;
 }
 
@@ -215,7 +225,7 @@ ice_vc_fdir_free_prof(struct ice_vf *vf, enum ice_fltr_ptype flow)
  * ice_vc_fdir_free_prof_all - free all the profile for this VF
  * @vf: pointer to the VF structure
  */
-static void ice_vc_fdir_free_prof_all(struct ice_vf *vf)
+void ice_vc_fdir_free_prof_all(struct ice_vf *vf)
 {
 	struct ice_vf_fdir *fdir = &vf->fdir;
 	enum ice_fltr_ptype flow;
diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.h b/drivers/net/ethernet/intel/ice/virt/fdir.h
index ac6dcab454b49..1d72522f2339a 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.h
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.h
@@ -45,6 +45,7 @@ int ice_vc_add_fdir_fltr(struct ice_vf *vf, u8 *msg);
 int ice_vc_del_fdir_fltr(struct ice_vf *vf, u8 *msg);
 void ice_vf_fdir_init(struct ice_vf *vf);
 void ice_vf_fdir_exit(struct ice_vf *vf);
+void ice_vc_fdir_free_prof_all(struct ice_vf *vf);
 void
 ice_vc_fdir_irq_handler(struct ice_vsi *ctrl_vsi,
 			union ice_32b_rx_flex_desc *rx_desc);
@@ -53,5 +54,6 @@ void ice_flush_fdir_ctx(struct ice_pf *pf);
 static inline void
 ice_vc_fdir_irq_handler(struct ice_vsi *ctrl_vsi, union ice_32b_rx_flex_desc *rx_desc) { }
 static inline void ice_flush_fdir_ctx(struct ice_pf *pf) { }
+static inline void ice_vc_fdir_free_prof_all(struct ice_vf *vf) { }
 #endif /* CONFIG_PCI_IOV */
 #endif /* _ICE_VIRTCHNL_FDIR_H_ */
-- 
2.55.0

