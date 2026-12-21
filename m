Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822525;
	b=WFl6a6pSLTaAvOXFa1U3hhx8LzIPP0AevopoOMMQFK/kkNjb6JXRYGDc+Q+j3RMfGBIK
	 RxJiMu7afEtVskH3nfBJY3fh6suRk3ofeZKDPGafMAQs+eokfZwdt0skdp7T7Oy7LE2nu
	 JYSvN4HZJ75pOjYGhIWx/zozJiQvkmSHJgDVcZjJ9ueDIowjz+ujQFtwMYevF4xTSJPUI
	 PxSLjsDltbY3ZK1ai99GqBVyyyWz8vLGDc0Yw/kMpqik3j3vmDTs9+8HmGM8SwfI46ENN
	 fQvSpFkWyLQ/49TeTKPVqTlz8MOtnfRdfNjx51dE7PlGZO76JTFX5oc3PNEQgiPZmGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
	b=QS594hfZLsJyaC0h8lMJW28Il06Y2sBORBYeqq2qWKC/2eNxQrOospOsjPJeFitSvuTo
	 zstn5Bt8Nt/ScPDmGLYXVnVVVMDrnIjOKeUz1ArYLdCCps2YIG4aWI+YY4HCeJiq/Uczh
	 ZKPqyNj89wYSAsouER2yMa0Sd06Vw1mBneEtlqYRlbzn0ge0UCaofOPcyZ/47rEvhZS2b
	 9DgQvxArezviL7wVi2z+WHZrKPMJLhFaDMOqPhGSVBjCFiKk16pO2XeuMaTQw4bOy7lVg
	 HYlxW6vqVlK7mxwh/p9Eiw5e65Ysi0LBzzvSNZTUNctLedd5N5mXYPBgXb99SHih7lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxM3FCRk;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC911606A6BE
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC911606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxM3FCRk
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e04eda5aso27022297b3.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822524; x=1798427324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
        b=jxM3FCRkJY7SAdt/GVDSrDtGYkP297HnPB5Dz/YFaCW0hsmgxCw9W6kuk5h67iFX4H
         cyehkD9mX6CeWPYKu97o61tQtBRGhpafQ7qIryMgez65VAhhT/XxVcbB2pq/kiBzRdbo
         AclWFXdjA4u/Wrobqt15KwTZQCf5mx6/9R9a8jfwLQL/GdKXtZGWQjdOwny8f8hkBkto
         8NnjtqIdSxKjc/Cl9FdYzeBv5SrZk8GMw97nhvcmzUvGNVNJuaT3+osxCznn45LX1LC5
         BKqGwUkq+StGoVhzz8psQj8qbBkyNvnd3voXgtAaIrPwhJ4+PSfowr146C2DkvH3BTlS
         9Lqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822524; x=1798427324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
        b=e1wZ6NhZQfgMjeyrsDVcjfIp9ZRNGzXf+dm1k7Kni5ajg+1KzpSwCCFtxo5a2G4qeh
         IBb+ph+3lrmHQlCB4TQ3MPCdcoJWQNz8FbrfBfq3o0Q01Gfmi4NJw4M/4iUFM9a/n5Wh
         LtEkBhITwiKbtHBjHFxZDWtZcrmYO33r9cxExJUaK4YSX+pqsk+FYXBWI0YVMMJbOyVE
         Z3HNNcA7F4EfvXOTzr0otstibm2GIXimmMsYBt+Zb1mXyPRTEX+qYqNQ3Cldl457Qsjl
         rfmlnbhQt5IW/B+0kpqVbeaIhdzutPT+i5b3fupy30tPoNTUmXeDFRt4gHyBLtxeNKaT
         LmpQ==
X-Forwarded-Encrypted: i=1; AL+hErEhW2uOGqLCX5UkxZ2IM6YLu12pGl5YaZe3VLlIC1sSFgxnO3EVUI8zpGlVs2wuP7siNt6UbCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8C/w32/7Hi0HKXuxYQX+JPJla1Za0k7qzzKzWUQqjJJ8IkToz
	AFxyJOKkG9RFhAL2v14K1tr4MbVujXkCQHfSgMkFfMSy1T6i1rfhXL1M
X-Gm-Gg: AZFdTZf+tkUOkv0GY2SbkgS/4W3OWyqlKUu2KYEWjE4x5Y0O9MpUehsJSf5v9wjD72G
	mcrXNt0gyzjH6FfjYGAtXo0SU//2Yg3DaOUbbzNfXYCKQsp2uKW1zkdWtDaJipnvQo+FFEz0wjT
	zppYW1Nl4M5yth4KM892OrZskAu9a/7jiQrFsw1nxAOTfopcPqklZtV/eQsc9PSnLRVWXxhZDEd
	DlzkbuE8NQ4SYte+p9e7GvVA15KfRdGVrkmZdSOPH7vqrGKECUWWmtvdWGhy/x9dFQE8vAa30xF
	q/+CFeP4ubyA5u5Tjj9gWM5nv3LXERNqi/88uF4U+X2PgzeK8p8wlHa7sPLw4sReqteK5o3DQBh
	DLI40TSBNQ9ijmavqhiPRw0ogaKg6c27uWWEsqqlld/RxcxKhe0D9c1e0NWC37Z787cvARHh1tJ
	wNypw8I8LqJ8XCSydoLNAS/hJOapMNQV7pxfHpZmx+vpWyh+HO8y4FmqZ1q/01ir45qWptgdkBS
	JKbpmXpBNDTSbS+nPzn85YYoQkzdwyggIP5j1dQ6U6hLn4cC6emg7+R/JOVkTOcu46foFvS4/FW
	TfW7bL0G71rsZBW/vmpKlyEZRQ68sAInFaUJdInAnvoEuZ/YfvMYOZUe44UcwzW8MHrIxaP1P9R
	EbwVo9jrW+i3lmisc2dmSZBUaqDk=
X-Received: by 2002:a05:690c:113:b0:8b0:c71d:2b2b with SMTP id 00721157ae682-8b8e33ed297mr25982237b3.45.1797822523930;
        Sun, 20 Dec 2026 19:08:43 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:42 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 4/5] i40e: report VF cloud filter delete failure to the VF
Date: Mon, 21 Dec 2026 03:08:34 +0000
Message-ID: <20261221030835.2626358-5-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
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

i40e_vc_del_cloud_filter() stores the result of the delete in 'ret' but
answers the VF with 'aq_ret', which is still zero. If either delete
helper fails, the PF logs the error and keeps the filter in
vf->cloud_filter_list, yet tells the VF that
VIRTCHNL_OP_DEL_CLOUD_FILTER succeeded. With one delete pending, iavf
then frees its copy of the filter, so the PF still has the filter while
the VF has dropped it, and the VF logs nothing.

The handler does not look the filter up before sending the delete, so a
VF can also ask to delete a filter that the PF does not have. Whether
the firmware fails such a delete was not checked; if it does, the VF now
gets an error where it got success before.

Use aq_ret for the result of the delete, as i40e_vc_add_cloud_filter()
already does for the add.

Tested on net with a KUnit run of i40e_vc_del_cloud_filter() in a QEMU
guest, the firmware replaced by a stub that fails the delete: the VF is
sent 0 without this patch and -EIO with it. Not tested on hardware or
with a VF.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: e284fc280473 ("i40e: Add and delete cloud filter")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
How iavf handles the reply was read, not run. The reply carries the
helper's return value, as the add path and the other handlers in this
file do; the add path got the same change in commit 4e20655e503e ("i40e:
Fix adding unsupported cloud filters").

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed8..a5b8cb9b4 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -3789,7 +3789,7 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf *vf, u8 *msg)
 	struct i40e_vsi *vsi = NULL;
 	struct hlist_node *node;
 	int aq_ret = 0;
-	int i, ret;
+	int i;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
 		aq_ret = -EINVAL;
@@ -3859,13 +3859,13 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf *vf, u8 *msg)
 
 	/* Deleting TC filter */
 	if (tcf.dst_port)
-		ret = i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
+		aq_ret = i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
 	else
-		ret = i40e_add_del_cloud_filter(vsi, &cfilter, false);
-	if (ret) {
+		aq_ret = i40e_add_del_cloud_filter(vsi, &cfilter, false);
+	if (aq_ret) {
 		dev_err(&pf->pdev->dev,
 			"VF %d: Failed to delete cloud filter, err %pe aq_err %s\n",
-			vf->vf_id, ERR_PTR(ret),
+			vf->vf_id, ERR_PTR(aq_ret),
 			libie_aq_str(pf->hw.aq.asq_last_status));
 		goto err;
 	}
-- 
2.43.0

