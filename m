Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726409;
	b=w9KDzB5Buj9/gEe+MDrQdfjM+iz+uQkm2A9I0RZly9HBElQ9LQFnkDlNu/ZLx2KK7G0F
	 5PHb6t2CU1ClRQVb03WwSRJlAiopO7rjILw/P7DFRWyh8SulcjPMaq7GmPAzBZzi1yBcS
	 YLMyH2iALtc+C5S7jdTwTw/DMOX3BMNKNzhCGdRG9fo+jgePoOMLkPqekfuJ7TvUfQJit
	 +yRBgG1eHmQmYbkY9ylcJ8RpeXfqpka1iurYASoTr2frDvGqazozXhDMz/lSlGK99DtVN
	 WIMnJSBMoyi4tQmeK+283F/QCd/CTctYuIfl9LV7iRf5TwHk5QJHOAcPaxrkfonPeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
	b=R9kiv/aEHoEWLAg2dIc1qHQHAMAM8amGi15r0QOd3yBsvgzGBEwJCnDulIzS491718TJ
	 HXHFJNtXNfBSNbEm0lCakVdpY1zu0SU2b6e9Ek9lj9aaDQzA5X3ajBHdFmx8yetvtIp6N
	 3ke0AMuyH2q8+LkGrAxPofwJUMV34scTh2hgORMreM4QpPgFOXz6tUhZQiwNw4BTAwsyi
	 eJxCMCtUIWnQLwXA6/dFcme54cI/fvZ7Hxq0jfALu92Q1F/ey+24TfKsKc6VrI2s+OlLT
	 xHwA7hsXWXQAC58CZGlR9uvU2do3RcGWPAXsQGiWL52niQZNgL1JJvEIByWGKheZTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtiPiGhp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6439C606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6439C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtiPiGhp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5228273f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726408; x=1799331208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
        b=ZtiPiGhpL8a/QCwcQareycsMxQFJ5tSuljwyjg2stcUmCOWMvBJ5a1pcHu8LgrBu1Z
         jArJcN8MeXBN9Gsha0S+j4Y+sL/Oqu6ikP/3QJ63CIEdERU0jRA7GHZhfCw1J1++wZX5
         VLbRawXWzl4hF7zFoCQnFfIH4Wwd4xuDqvkIyalLAErCyfao6/hf1ZO9vEniCMbktIyH
         0hQLb8MX0CxOcb/hGIY3CddPdRMFAw1AjOTeSJ9ynHuTOLZ5NBn6G03LsbBPWNx6CVXW
         dOYQwiYgy+0pz5qyvtUPt5BAmjLIWDWfiqI8MkwG4g08nOjKdhGPPGczxz4lz6Acbf75
         gqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726408; x=1799331208;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
        b=yIfTjdr3+Nm+ubLqIY+5mcvFNLEGOrcsZEiM80NBIXZqFmKbhRErfwOYUh7ivIO1gz
         PlNMQ7aHkj6rCdbdMIPILVYLkiIthipTZ2+NajhkM6GuahLpfJIrxb5Dpo1Jfna9ZFaG
         N11eiaFk20D8+7V4K1uG2kXPHrNeV0Xc874i6RZV88464m8OkF/cCtoTJ1vcNU73FhHo
         T4gw1t11XNwyOxQMh2XJmk9xmgt0GZm2IuLpUCJCQuHEL7nQLPj680NqASvHlnkeXBNu
         kU8feXc1vHc9soIuoa0keZaH3bIZLRIord4C07vRTZRQ6OHwxxHmrHWqURIWOG0XZ1c7
         nZpw==
X-Forwarded-Encrypted: i=1; AL+hErHpWfzAirgEeMDGV05rHA/VeIrYReTQg1nFNxVgxbIz9hZzvMgrl5XTQkW0yWhsm3nVTiO1Bgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPhQ+9PlI66gIHkpmMl2EE23JUNOXxYl6E+CyX6emYg+ptkicG
	n5vuYkqdTJtZxc1J+ARI0GCz1OtnV6eKZIRPpGdZItYD4LFvBVsbNcTBdIUqMEuZNHFnn/Z4
X-Gm-Gg: AZFdTZfrkSf10VXnMUmD2AKRRuNC0GJPJeIoTacRjnxqXttiZGs7ZqqRpwcpnxRiWyT
	LEPJ0eXRZss5K375mOoWMOY2pjjroJQM48pSikS+gG8VB/ak/JvMNjvb7nfvAAlUQf8RvYOXziT
	V+HxLuOkmHpNY44b1NG+aRxy0F3V3NwGhw7n8cxI+AcQ+fEibOwZ6mkaAO6oEAwpxIKP8VpS/F2
	xN71vxrKxPZ2a8thQ8Yy8sj+4bNihSYtX3DGTeOp3DLFoanFKLka+GeYeffxZHdZiUv42Aj1S2r
	K8WBq6/0nV1QqYhv6TCSgl4+Vhz7C6NWaqhP6+wRVuckBhqHOtxmtls8BRqpTUGJUkPZqYRlXOg
	bKTVuf/RE8TK3ACf5Zm3UyFxk1guJpbie1nWJ6dPu08dn+GXlmGb+2DTFsurx9sYzPHY7bLGAJZ
	WeUz06mMShAfwPEKQS/82nAb0spUV415ySJrp7kp6MjxvLWtHjLaLBiUibpKalqSN8WJNGAav7T
	QkeOHjxp/TP4cHN8NavYyMrDYikpFqjaEt+uOmVas2E5/SWkRkxnbtWCYGp7dhwOcJt01gvHVeq
	sVsVXV5IjNyHKi7cj7xpWyIzSDLeThE=
X-Received: by 2002:a5d:5887:0:b0:4f1:5b9e:9234 with SMTP id ffacd0b85a97d-4f15b9e988fmr31131505f8f.13.1798726407788;
        Thu, 31 Dec 2026 06:13:27 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:13:27 -0800 (PST)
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
	Avinash Dayanand <avinash.dayanand@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 3/3] i40e: check the number of queue pairs a VF configures
Date: Thu, 31 Dec 2026 17:10:08 +0300
Message-ID: <20261231141228.366722-5-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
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
 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 2c17b29997..5e03b13e0d 100644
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

