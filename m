Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292832;
	b=VilAadECAFge/NWHR2PdJn6YSoA9eHvYgaF/G2fxo0YpygUcubXsaW2WDkkmt5SmlLzl
	 8mAFVS8iXhODenLl6EXu8LUCissYavTMBR1d6nRS+FrFpdmBbF6LxTfZOkjV7LlWz8NaF
	 0Q6a7kGk1gzsLBNEKpatzejufhVO2pmAZcb1ApwkMFt3bq5Ju//in+UHLsPCBkWked+it
	 hK4qZ3EjnbtW9Hfhanf1V5ZCutt3Af3oFiISNdMCy2KE4Rs8UQKE9IvObVUIiJqnovlXO
	 rrKO/neBnh8e7QZO5er4SOQT4itTzHkZM6cOveweBkgLIAEnzDw1qHip8zbhuzKJ4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
	b=xAq/FsM9AYWWLM+1Fr20bErcBXRS4SqNTtAVeQ0KS/uWOCqadR+l94y1S+wOk9FTuod1
	 2sOUavrQhL995K3GNFSwDQamm34b0YF4AKogdicSRZizrs5SnoPGg8zp3+FX9OkP3XOv9
	 KmGRbu5uXVcq0t6g0rrXM7v6KwRsyUB0fuol82FAxG28OSOlo2JlBSUYMV25UctPIMdm2
	 4cdcQGWi/yYtIl8RlM3mm2eL6ZXJpb5+4qA7Nic+bVUEL7gutqPjOLz8dnycw8NROwi+U
	 e1v28szKFupP41gwGqsLRF79NflsdmV0YFB9yqv+0B25tkbD/Whhr4CRs5sUV6rDsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPFw9m9S;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB67B606A32D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB67B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPFw9m9S
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so312327c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292831; x=1797897631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
        b=cPFw9m9SqU1p6vcChkwYplQEM3Qhseg77186G09J11H9X3fXAF+0Ajz1BpfwL1/+K4
         Ir6h6fLQ3V+2qTBfIWg398Zjfis6RZAfQs/nbwrG2tiAiUsY3IQk/5oIFY1iROWahx6l
         BVGpm4rOx/P1iARD36cbB84UH2KWREFNTAJcbQQcJzZLT96kW8o406HCkkI/OkgV20dK
         m8laWGaJ/qqdPVuC9VCL8u4zVd2KWgIDv+9Kmv4WBqrzEWzH9uqS16KGytR1rGLxrB4R
         gNvQQ59LGFdsuDteN6Z20jPg2w0wLtjGULkEtOe6MYlxdiyHcxlBJJlDa+HMsj08u9aw
         SFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292831; x=1797897631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
        b=TFxp9U2nz2mbrCfI2XsnhL/2P15sUFpq4H+Pp+JtNCFWbilqyaPm8rSWa0VpZPKpmw
         wKIsOBd/cDXlSf0Q5t3QrmR4ppltg+4c4fvs3LTfVcmfTtvsK6pmzFkIylfka6bgjKDm
         6ctd+XEEa3POxJ5VKlcgT6yOPO/pdAmDUubvP9+dcl/dUjnzVZqrtqNHuab3lQ1fzTwu
         wmufkz1PpoQHkonUsgci5jORE3DGpgLLWdBmA5sHU02gERQij6fo5XYGz2gOCCpD1ZtF
         UjiRTZ5gKlI4/gtvT6vHhAKoACxNtHq3BUj6zgW4bUaCPB9mnKh9pEF4N7Q8L+Ywg8jY
         XEoA==
X-Forwarded-Encrypted: i=1; AL+hErEYO8Wxk5aVZFbVcEDUEUMhsW913lqn1iBaC0RoJJWYrnXP0GBf2WDW4Wbyqrwv0cGqmdKH7Zg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k9Rm8yeZqhOK5jmxrp2oJMzi8w6Z+/2E/OGoq40Vp36+XDfOX
	ewAIWfDfqeM4LQf8y5/Dgv4b/rtjC+O9sKPsfjoktToy6BVu8saqzN+pC3PhyEfxft8A1NbwXOB
	lm6GDZJQ=
X-Gm-Gg: AZFdTZdOjUJtbBo0gyLBjtqJV43NS4FaA3qRLIW1pxPB8eyQtMvmVFis3AX7R6igsqW
	2NSHWYq7n+5M5awmSS00tBCrrGpjRjipZuz4T0jGzsZpHsjI+7f99oTQedNJCedsEi76dufWrl4
	3/3M1/MRPSb3VNv96T5h8rhaMTT1Otz15adAWISFEe7OuYzcBKLdhmDSSWiGKOSw29iDri7w5MW
	wx5Y9YeJ1T2awGhvt1ylDbfrhANNgP4iXt58aZZ6geBbP+X9cGPYJntoJAOkojABxpvme2RcZso
	MkFZ5ZdsrE+ze9slSM7Xg6uoZkbxR0YloeFe9yPR2v2GSNiu2WDqPX0YunzJQo3oaxmT++KV0MB
	QinBZnwFFqkMpCVCXqq4gKhQoTEHyZkPVwc28I4M1C3vjKgNnnBrCU84Mj6/pwwvuLzmTuSRNXv
	ITyQ5EW4/49anhY/hBCTJ7fu/2PTmxyVkjmL75GzwawEuonc9nro9aEnPNJXNJkKARL/94BXXpq
	u90D2f5I7KMUeNXZYqmVerA1oIx6SFqn9vfCV/nvmHyqqJ/zRCjsnm6KiNn7OdUF540eOnFUhJw
	CwuKWqj3eNZLubRqK/02qkD+FRGCn6kHl6CaexvkUdehxxhKTqR1Hrz/DbBrUd+kRSmrhnLT98b
	XL6PnjquMEkR+RTiXUFNBuSbOipP5k1e9Jtcgb802nnfSTsNX
X-Received: by 2002:a05:7300:542:b0:389:9758:295f with SMTP id 5a478bee46e88-38a40b4e207mr425465eec.29.1797292830865;
        Mon, 14 Dec 2026 16:00:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:28 -0700
Subject: [PATCH net-next v2 1/2] net: qrtr: tun: report the file as
 writable in poll
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-qrtr-v2-1-3f7bc8d87107@kernel.dk>
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

qrtr_tun_poll() only ever reports EPOLLIN. A write doesn't wait for
anything, it copies the packet and posts it to the endpoint, but poll
never says that the file is writable. Anyone waiting for EPOLLOUT waits
forever, and that includes io_uring, which polls a file that doesn't
set FMODE_NOWAIT before it attempts the write.

Always report the file as writable.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/qrtr/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
index 9726db31fc7e..3115cdc7d08c 100644
--- a/net/qrtr/tun.c
+++ b/net/qrtr/tun.c
@@ -114,7 +114,8 @@ static ssize_t qrtr_tun_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static __poll_t qrtr_tun_poll(struct file *filp, poll_table *wait)
 {
 	struct qrtr_tun *tun = filp->private_data;
-	__poll_t mask = 0;
+	/* a write never waits */
+	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 
 	poll_wait(filp, &tun->readq, wait);
 

-- 
2.55.0

