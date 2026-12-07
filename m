Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635835;
	b=5ZykyGI3S0NW1DmrTqVa2IJMqbcIfK7fH0oBrbJmmoEqU1EEBsyRI9syd9XG07IY+D4a
	 +NzYRlGGNPdq53Wcq/ZrBiEbRh1BIAOrOB4cVY7POQ0qTDHN/Hni/IQWqHBYAEsPllr0Q
	 vgskQLYYJ5101+Iq3v7qpB5xIN8DxSexm5QSUBxUOEHRJbAcmIUwOIpOZZeme2aUXdjVF
	 dC+FNvY+2g3x0feWKkxsmqXh8G3tvjyBXwl8xAyedcXCQRiEinBXnLphQMnlIh18siCqv
	 MR0XEqWRy4KcAdS7b7YnXA0hJcaddqWj7rnJ/H+B9NlrsWbkYICk9QptznXLSPfY0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=0URcTFX2K55YQgjkg/IM7uTH83KrsFJUldxLcNUUhrY=;
	b=r22ZLJFs7OJ62nN2sQTzH6gFB/Q4iVIMP20Isqz3e19nHfrU+RRajMbwYNVMEdXEAZpN
	 0Nt7gxW6nYtPm5VBSeVCw59a/Hrf5TBY/xojZap01F9o84bGiWfCDBaOU+8cvIqOZu71z
	 p4TgHxg68MNFvuIDVLbXuxHFpYfleuDbkE7nrk49AU+sjRa1LzVm5wgoiiSxZ3G2Kebv4
	 h/Nn+yo0N71fQ7E+qIAt8AqPljQnh2vpKSkz1TbqffgmJhAvH7qR9wf2X3i27CsqUSdz+
	 BvAKMA7DWYS9WD/ZPZO9vCjdkUl98/K/E+4fDDISm7expqDiCoNiwhnIByM8JfekGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Abjl4S3k;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8514D606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8514D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Abjl4S3k
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2376246b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635832; x=1797240632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0URcTFX2K55YQgjkg/IM7uTH83KrsFJUldxLcNUUhrY=;
        b=jwsNcla3e9Y17fRie8rEVw9heJMq0Pt/eoIAlQafaOV2s/a7hXUyejDZgwfYWHRq5k
         WpwCJdvqrxyCSVPwVIT1+6FO4T/QCq6XHrjDcjEhs3WOASw1fYViTPDdVGQIhX2OVN9F
         1Xn3WRd7fQJDwW9jMfSm7pgQDIshHayi/Wfb+Nl1BRf5PWonz50PAnuyoxD1aN0m6G/f
         jY2vQi1U9psFWFowwNUt7+D0lhP7OsbnGG0gYO8KvDEdOB7b4tXbP4oIWsE8DzIKUcSW
         EqtoksbkT+EqiQdTr3l1cDgQzgub42boO8nw/nyyktZ9lm1yo4uIT2m+ZVV11UY2gSNs
         3Ftg==
X-Forwarded-Encrypted: i=1; AL+hErEV3tAdihSHMNFp9Y2lgjhfKYP4Yo46xL21eXtwg2KH6hwz4lDkenaKNxqvzWSELGwmSvuHsNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc55mAOBlVIMi8C0GrgRe70siw0z7b9mRUGoYqEtGNaCzEyoiA
	twn9dOxCt5aUgJioEeYOhAjNcVUPWU8TqGYos9Mp/5dkayc2Rfz2GBFtxo9asjOuE+5xp/ldHVg
	zcK9+8QIc515puipnqJAaQOXnI41q7N7mt8bzO5yoaHMvpNmreCMzLIcYnXoHgfhsc9VtatOvoa
	h9xsDb5IUmX03eKHLglxWnKiC6ifWsWf1JfbuzQlHc73RU41JI3VdsJS5aCYTq2hm5VfMCrzCTY
	xFyLjHxx4c=
X-Gm-Gg: AZFdTZfP1iVh6Q1lZrzQiOWm4DfmM6sPsEe/nOW5Ozz+oPRvMyN3BVxS3ZQ46rJ+qEG
	d4fkCKF1h5S9Mxr+eKKZpoAYF246E9IW1BwlrsWhJgbmIYSwNAWynwcS2YpQtbVMwiiBo37fOg2
	7tYQj1ZRiEUTmMLJWLyzh7dLR3Ymz57YaXNLPc7ki534xGJcFz98SMq4K0ExNa/P05SeTOTMBH6
	GHHPuaaatpMHpOuNH8VYEmPDn1qivWWgWKykUpLUwg1Hpy3eaiQ92t1wCHQMXGCGil7F7z0wWre
	u0GOhG236vZI/u+RuIYqwiMAWwAnpBwWX3eHLSu6drPHHRCMGWgTj15LlnzPCx9NS4S0KlPI6JD
	TZ1vajYXEv72kH4uoRtBDtYBxBhjyo7QspTYp5gastdFcCOkt9osr32FFh6Ku8/da+j7fJGzTLq
	SQp1a51wense0AEi/U5siarc3zb4hi8oDCqrM=
X-Received: by 2002:a17:90b:4c50:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b5e063eb70mr8977821a91.20.1796635831647;
        Mon, 07 Dec 2026 01:30:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b7e462a7d2sm3462228a91.6.2026.12.07.01.30.31
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:30:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso9563273eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796635830; x=1797240630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0URcTFX2K55YQgjkg/IM7uTH83KrsFJUldxLcNUUhrY=;
        b=Abjl4S3k/4WcoAz/zzLCu+Y/dIUTt+nI7pwy7cWz9S1P07gCHwi8CxA2K7EOB7BOHu
         utpMDw42RJqhAXfFq5kiBVZLg11btTYNE0MDwbrlDoqL3cqWptvQ5VCf8VnSrOHB4lR9
         au7pmhQo5nsQ8o8oSnCEsiy00qJ4kSBhu+ltQ=
X-Forwarded-Encrypted: i=1; AL+hErEtoGLh7GdzlSVwVjydzWlwG4wqMq6gGXnwCN/ZgPV6yN43qs7mTzDrziPf1kK6uiUgVkk0yFw=@vger.kernel.org
X-Received: by 2002:a05:693c:8206:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38752127cacmr11414084eec.17.1796635829890;
        Mon, 07 Dec 2026 01:30:29 -0800 (PST)
X-Received: by 2002:a05:693c:8206:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38752127cacmr11414049eec.17.1796635829140;
        Mon, 07 Dec 2026 01:30:29 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36773876eec.16.2026.12.07.01.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:30:28 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net 0/3] bnxt_en: Bug fixes
Date: Mon,  7 Dec 2026 15:03:04 +0530
Message-ID: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series fixes error handling in bnxt's ndo_queue_stop/start
path.  The bugs were found by code inspection while preparing RSS
re-flush support for net-next, which will follow once these fixes
are merged.  With RSS re-flush, a queue restart updates the RSS
table instead of clamping the VNIC's MRU, so traffic on the other
queues is not paused.

Patch #1 fixes bnxt_tph_update() closing the device on a failed queue
restart without RTNL held.  Patch #2 fixes queue start leaving the new
ring running when a VNIC update fails, and the core's retry then starts
the queue twice.  Patch #3 fixes MRU update failures being silently
ignored in queue stop and start.

Patches #2 and #3 were tested under traffic with injected firmware
command failures.  Patch #1 was only build tested.

An AI coding assistant was used for help in preparing the patches.

Pavan Chebbi (3):
  bnxt_en: Take RTNL in bnxt_tph_update() before restarting queues
  bnxt_en: Unwind queue start when a VNIC update fails
  bnxt_en: Propagate MRU update errors in queue stop and start

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 115 +++++++++++++++-------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |   1 +
 2 files changed, 82 insertions(+), 34 deletions(-)

-- 
2.52.0

