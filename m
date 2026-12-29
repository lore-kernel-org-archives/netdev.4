Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567566;
	b=CCTP9GtznhyGCBOuUReif4n1OpqEQzeURpHGGhJ84QunTmTCFsf/qQvb3ANzIkN2cfKQ
	 8Kz4xGCws50mlMNOAwYHmqouPHm5lli+vnEyAGWMPTyy4zF7NnB/As5gdg95gtRbI4Wdz
	 PcM8hc0fjBLhCIW95Qx9K0tKIW3w2khgVc/Hu0nxww3IlzuLisJaZHgY6YhVC6RYUeGtC
	 tGeDSKblv5KbL85oHYMdxZynAmuTpb6YyTFRrFwOU3m3UciOj6QSHKBVnhpWD1dbo0y/q
	 gp5VEHDik/IqMRdaORiOikNAvzYnKwyljfjcy6ARVx3kb51dMeBjSrHo7NFspFdMmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
	b=utv87e2ig60wnpPqv+QRHdVD/WYfhSu2PZgQtVS3XwTMIxXJQJLk1SVhCPrLGsySWiOC
	 WPr8e0an/doSilHuSNIb1wb7y2/3LA6+b44cJosFohnegz1rcMwPAYhvgSvjBB+dQeXMF
	 T0JjRG1x22ckNnTDkh33CB06Rq9nQVSrTJ4PxKfZt4/dRlphQ3fjVeq9HuQA1PjTE5gBG
	 eHZbIHO4mGFI4YkMb46HXL/6r6Y2HYPMefm4Zn7ztxVz1wLabaDGVsVlikwnwfgLc6nI6
	 cF2XIfPdjmj2mDYSlGYcwzvSRhkdKBe1uvlBv+C1cBilaEczuuSqC3kodFI+GQWrBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHoIOgtD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D596F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D596F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHoIOgtD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so44004435e9.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567564; x=1799172364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
        b=fHoIOgtDk0nana0ttTG7182L8TpowKpPGP4e7aWMZ9bVobUtYMWFJ4MB+765xflhis
         Gab4+tYRoyeyMPi0KUonknz/aP/cu6DH6MlooYjYg5Tft2SThyXhtF/F5WXT8DXKCu4v
         DW3i7fPS3osAmSJdIt2Jg+xDHKK6FFa0WVCNn24P8neifUHQ8jEmJMPhjSnH/p1ijvTm
         Tl1UGEaWVhuI0yCqfsecpGYHdtZ+McN+0Fkj9Qt+g24J0xKDThMbGve6OCq9E2yPhcWo
         AIOvU/jqBqgTPbxfJRS1+zVGYUpLCIqJ2iozYdYFd4l08us6vibJpHr7oGY/hQK/yjRt
         TXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567564; x=1799172364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
        b=1QRn/6UuSNKuRPz5YnQ6+z0VgIj88yIlPC/hXI1EGkM6GT+y50Ilvy6ykxKipF6/PH
         NkA/C5BPi4NRDK1qpHCrXgC7Mxk1/3mYQqzmCuYbFRaaLzQjy8zmQYwz1LVe45pr6Sbi
         O+o5I3uENR8cpawbeQ5KUbM+09mnqg6ugJvrvTBjifhM9DOR+km9E3kVhLr5myTlT6yD
         tGwlIGFfLES5jYd3v98lvS+6ScJCHfu3CXllE3+azU/HJJBKQsszkvTre+DtqIl6NqL+
         im3MzrQok+m9BEg3xzO689s4iCFf6/hgIOnsYwSuKdVADSvqoKWY7hTPOPYEMZK82/sl
         mqDA==
X-Forwarded-Encrypted: i=1; AL+hErHLX5hh91GWRAtYRzS27uxB+i5OQ1vaIo3KYBu1sqArMqM4g5q1jSlTRAAXhAULVAcGjEgSYHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwnZjIaJOHN/mU3XQxfbOeQutBTUZsUbPDDbsAKNOFswJkprIr
	KVXM/SazEHq+6l03OXzr3qGuA/IT8Omeih8UvzT+kPU5OnP6rECmrCPV
X-Gm-Gg: AZFdTZec19TjlVwxsuT+xmZ0NT+h/7xCPk8x3kC4s2ocARiBQznmmwGx7TH6l2wWsFf
	BIEEwl9rK1XC2os8ZYNiG9SrTExduyG1+tszzFeKRziRaiiO4eIOVS7dpUGUZxHgsQa0rb5XdxL
	CfFuf+95/lhe8zdKIu9+egr3d0nRlfmUk36JA3j8fvwepGyvAuQd/6i7tMY2i4EIe0YT3U0NGqX
	xkGusyURrxLaO4Ivbg47UrQPDO4CEN/7GrxjLYQQ7tt+mSVGXX2ZCWRn8pN31L7TSOXd/+fHK9m
	vYxNIQ1YNbWRdj+hjzhe25LyQEaDepZmsn/P8dk2Dcp1n0TIQRh53YlHkMTHq1BCf1Ai8ptColP
	J+met5AR3+VfFI3momb8CAfrggmukkjjBqoKWTFdqXeIQRRsTz5QztLYlijwIaIoiGwmmENv15W
	i2SbP+HmpmM8qL/2pMp8LadacXzEV1Rrl78Rdsj75tDYtGKFFs7dZH5YOZDevBFG3HUmNE/5V6U
	7Ww1ImFqAxeAggBWRNKs4qLB44hqeqYKCwi5kW9lgkuW72nKzVEE0ekJaWuwbOXm91cOVh/tNx7
	CfKAl7WpW269TymdqqHMfItR/rgw04vQNZRcAchW5GdqRCV4
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id 5b1f17b1804b1-4bdcf8b7635mr399718275e9.25.1798567564135;
        Tue, 29 Dec 2026 10:06:04 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:06:03 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 2/2] i40e: check the number of queue pairs a VF configures
Date: Tue, 29 Dec 2026 20:58:26 +0300
Message-ID: <20261229180318.585680-5-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229180318.585680-2-omermetekaya0@gmail.com>
References: <20261229180318.585680-2-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i40e_vc_config_queues_msg() accepts up to I40E_MAX_VF_QUEUES entries and
checks that each queue ID is valid, but not that IDs are unique. A VF can
repeat an ID to get vsi->num_queue_pairs set to a value above its
allocation. i40e_vsi_stop_rings() uses that number for the Rx queues, so
the next reset of the VF also stops queues of other VSIs.

Reject requests with more queue pairs than the VSI owns.

Found by Sashiko. Compile tested only.

Fixes: 5f5e33b69709 ("i40e: set num_queue_pairs to num configured by VF")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: send CONFIG_VSI_QUEUES with 16 duplicate IDs from a VF, expect an error; reset it and watch the neighbour VF.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index dc71f11f795a..81316b04977d 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2372,6 +2372,10 @@ static int i40e_vc_config_queues_msg(struct i40e_vf *vf, u8 *msg)
 			aq_ret = -EINVAL;
 			goto error_param;
 		}
+	} else if (qci->num_queue_pairs >
+		   pf->vsi[vf->lan_vsi_idx]->alloc_queue_pairs) {
+		aq_ret = -EINVAL;
+		goto error_param;
 	}
 
 	vsi_id = qci->vsi_id;
-- 
2.43.0

