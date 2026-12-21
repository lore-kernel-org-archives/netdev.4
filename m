Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822525;
	b=3roCMXShu9l25YNOPDTubwf5xos/w3TPdJVpMXXOWn+pHeQqlR9yOxbZ9vKdK4CsWpP3
	 M146KyV1Fa0Ns/8GsxdbgWSIcd0j7/cSpyWRvA2I90So2wr1SIdEj7AA67o7IHgrfuA9R
	 jfz6lvaesI0Juc0WZn8rgDMPToiAkimMee8332UbdYnsD5OKm1z/jfl/S3R9SzF5dkE61
	 EVj+KJGCrKCHb8Gv/0W9FgXyS3bNCdMy3cLzJEkwcizH+yZnZ3CCg6XFEvOG2wHBJ9O/b
	 AM6gPvyYeO5RYolLuGkamc1GdwIjxafcS8W61j8dm+IhSiq4gDbOcAMl6YDr9w0RYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
	b=L4cTWvnzkBrbJlp+BYBEt/5Ggk3Ophf5Ty0wjAgAlrcBVByloZKQJpU9XwWtY9gS0vqA
	 P5S0N0g0LNBsVZuPjlXAo2hp/xS10+VNWBlpWkrEyF/7lULmqu+4uqYpN1hlsv5TB6+Ww
	 DtJjlRdG3qMB0pPKU5bMCciH3RqwTCV1ranuzPimaa/uNRrPTmAWHM4vMvq2A6WBBPtjH
	 RffVNNkGZkxIZeemFNGV1pv/fy8jzF78pDkmUBGBBhR95iorhdAjX/QgUZZDD76cdsJJH
	 UcUq85H9Xy7bXEw71lEAht0vnyGeaGxEBGJZy6JEAJMuvJaVvA+ytriUkzmt/ilu+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxehX0g6;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDD606A6BD
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDDD606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxehX0g6
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f0a24ec2so7230497b3.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822524; x=1798427324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
        b=HxehX0g65nKImCSf0Nbmd0p8A0CkD+8ST/NoRyimVhaRYip9tWyZf60OrGJ+9AHktM
         nPQEwyb/PlvtHmQUM2PSJ7xvaCOptx76RfmbC1nj4rLMhfoDjUI4zj7SkA53cuSIWrZs
         zcZEsG2/CSRa/Q3W7zcogXNYm1144VAm79GaFv9gUF2RpNYepb4r658OjmvtEYxjT1ZC
         lqzCR/4ug7EFh3Olyq0OKgZUDYfm7qqrqIZLTC2ifPdgIqFQaS99zD1XNVHt2sU8jJa+
         A9hbGlpD6k9HjhKjbIWiWQkHqi3kUpQNAbpjJKt/pBYk/9+E10mk/4WQTsz3qzD2WEjb
         78lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822524; x=1798427324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
        b=QTrhfPn6axXcnhgPd6ijI0543PKou9c/H2y4iLgfbhDPJsSIRwUD+pylWg6p6utGu+
         +RUg+UII5xrvQC9DDj/9vwXpLQZHf2m28FJ6TrKWOMJGNiOXQL679A9C1MqhDb2NngUK
         BP8UtWwYJrCbiKB/HjvZWWTlm6b9IwwQslVXKCl0eyxJn6k2EGWw2/hwyAiVIlT2OFvw
         M4WqljZ07uygCNjsm73sLdEmd2m5jkxcnsafQ4q5a5m0TVfIspLzCruZp/Ztx9XWjQkm
         g6KoFWrNQaSU5k6nYd6FtiQvj4sMesX34ro7soHCfrfbqmal1J+We5yPX7nUplNO4cPk
         pZPQ==
X-Forwarded-Encrypted: i=1; AL+hErFBdh4WEhlOqLatRMsxbz/Bmli2rQ0XxEUhK2dHTsLGIrOPfrko9gL9F/7aFahGuAPTjwbPMl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/AwABS2EW12BYy6RZCFJdzDL9go5sfH5XVISKlwgEaca0ost/
	7kgT7A8hFThM5ExZ3aJkZB9ZjdzPqa3C3br/kGcrm7s6ioCVlhY6q+aO
X-Gm-Gg: AZFdTZcKMDzAia40Bv+poHhe9BmMvhQmD2TmljaswtXnZH2/8xdS6HYV/i+RdgmYIEH
	wHl6pTB2JjqA58UPUQL2JPbcvTZ4tVe+fifh5QX83AgIy5WRFg0urXNbSuVvBHD0HfZJhzdDggm
	QxhZm+Tc5gfeL/kp5VtU13+fWJMyANsdjBMAoL+fR648ICIWRWIBFh/gPxXkH6Bmb5JUG6aYzSV
	zfvT4uIsqlXMmO/Vu1x5Gs1XV4qAq/WBIBDb5CdKWrzZkFItAWhVoyKOeOjMSBJDKPK+U52qSof
	Iv02f69cADUcdOsC9YbRucHaoZpPtNyD7jQspsRvsNpsVEYFy0j1l4fe9gcVwZJdzT88bOzUVha
	CuTeKMqUJWxspXdRAGoJuT7qpgT/ty/I+/kgBkIeU6lSzOCQqmIjVO3vfizHVK0uoD42+D/uR5f
	qsJKTMmY1hzP13a4AwJJp1IjLLhuXJdjePXoTUECJugLLCELr+wBUrkbUPOnFDuYCUsU9D/Q2VL
	Ndl66n8TjW/lkjCLOh6v28h+H5xNg8AXZKqtYNYT4iUsgGW4gcifxwsmH3IHFWJlqtmgTJa8CWJ
	qzan4VxibrgM+TgW7XXJTy9muQAtfrSCOtghpi4D0G6R8fOvD196e6ohwqCTqFX25/auYVanbK7
	EiKJKwaihxqHc8gWmkFKMsqz6NKw=
X-Received: by 2002:a05:690c:dc1:b0:8b7:b6dd:f794 with SMTP id 00721157ae682-8b8e4a74da6mr17659127b3.3.1797822524615;
        Sun, 20 Dec 2026 19:08:44 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:44 -0800 (PST)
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
Subject: [PATCH iwl-net 5/5] i40e: update the cached VF spoofchk setting only on success
Date: Mon, 21 Dec 2026 03:08:35 +0000
Message-ID: <20261221030835.2626358-6-jameswidner2@gmail.com>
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

i40e_ndo_set_vf_spoofchk() writes the requested value to vf->spoofchk
before it asks the firmware to change the security flags of the VF's
VSI. When that AdminQ command fails, the function returns -EIO, but the
cached value already holds the requested setting.

After a failed attempt to turn spoof checking on, "ip link show" reports
it as on, and repeating the request returns 0 without sending the
command again; the same holds for "off". The check in
i40e_vc_add_qch_msg() that refuses ADq while spoof checking is on reads
the same value. This lasts until the VF's VSI is set up again, for
example on a VF reset.

Update vf->spoofchk only after the firmware reported success.

Tested on net with a KUnit run of i40e_ndo_set_vf_spoofchk() in a QEMU
guest, the firmware replaced by a stub that fails the update: without
this patch the cached value changes and a repeated request sends no
command; with it neither happens. Not tested on hardware or with a VF.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: c674d1250bfc ("i40e: implement anti-spoofing for VFs")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
What the hardware applied after a failed command is not known; an AdminQ
timeout also returns an error. The ndo was called directly in the test,
not through ip link.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index a5b8cb9b4..3591e642e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -4921,7 +4921,6 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netdev, int vf_id, bool enable)
 	if (enable == vf->spoofchk)
 		goto out;
 
-	vf->spoofchk = enable;
 	memset(&ctxt, 0, sizeof(ctxt));
 	ctxt.seid = pf->vsi[vf->lan_vsi_idx]->seid;
 	ctxt.pf_num = pf->hw.pf_id;
@@ -4934,7 +4933,9 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netdev, int vf_id, bool enable)
 		dev_err(&pf->pdev->dev, "Error %d updating VSI parameters\n",
 			ret);
 		ret = -EIO;
+		goto out;
 	}
+	vf->spoofchk = enable;
 out:
 	clear_bit(__I40E_VIRTCHNL_OP_PENDING, pf->state);
 	return ret;
-- 
2.43.0

