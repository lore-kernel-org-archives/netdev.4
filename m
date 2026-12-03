Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301509;
	b=FrbZ5kFWeGAL+q0TNrzoxkmdGzeNhMpgyNA0lmt8ZXHwlB+lgPIsBSvTqWftj4yPvnDS
	 9y1ij7MHVbkj0Aq1HCp8auk0PL3fyrX4BaaeLPl5mTGm5QRTw7/GGlNnHCh0F838KjEa3
	 XiSCGQYh8EjwjQkEmGX/gMxgcwW9yIbm4BBvNKsAdE1vX8Es0Z58+j+9NPjGWyHmnwOdl
	 gsI0AsePn0Axbxpti0R6JWd8KQSOcXNiM8Hpm9mot8/24bh/szFZ2AkIvhU8KvOlQDr1v
	 /IReq3SKoYtLdHXILg6kGM+VY6aHx4xvDw3kWw1axyxAeI3kxATf/Kudt0zTBvCrgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
	b=0r9atANsycRtsx6zJ02ehlNOe03nGx+4n1ur3N/2UfbUHs94S8Un3Yz1z3hi3RuBJ1LB
	 rvPROWpUojcab3JDAVcDvnfg7DogX/LXh0CocPaTUFAary0CiUuXcaWQxuRlaCYsgs2EI
	 xgl1UkOJzQnQbrThggj0EpimVzpN13SJR4miTCczDebEPMRDuNbI1Xp/0CSv7bzJwSWOr
	 5Xym4i4XnM7MnaxPJd6rvJPh1AFnclhrDbuPyQnwqFid/heS3eFjjLScw0+6+WktadUM+
	 kXA6Yt1nVIHcMvBOP0bu/ZmM5dFK6dHxsjFU7SaB2i68SX9OueQu5VHymbWH7AQeFgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03Ztd3QP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC61606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC61606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03Ztd3QP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so8283611f8f.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301508; x=1796906308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
        b=03Ztd3QPjee4A0Ss/AjydmJZ8JLonu6z7gvZL35CPW3dJDAx5HaPgDKtec094uMxb0
         0tOCnnq+eT5tYJBuRxN818WLVejQSMTXfFWWi8lVyp4nMcpDfnTj0x76f7OCwbK+axZZ
         KqGZGrpkI7jS0gVmMlocla946Oa5XMVJStzQGCyUQtbP8hEenoeY2ZGXX2WYyH5/RzLZ
         IegmsTMSuKFrSn4RqXcWPgHX5+7SVWY65pt+bEneTaJI0geq2Ty+tMvGXqn71aWja/zV
         ObdE3Wl3L5kbJnCEZRk3af7/0CsRFl35lirP4+IMef71a3rjfIkVP2JwQIj9YEA9Upij
         /fPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301508; x=1796906308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
        b=B/hEXtt3CcugaIAI+BDxQ+Ywd/PzuWFauzupeaFddEzzxynHboYpSfBW5Gg4QaJpu5
         cQUWVy0jajAMsRo/au9avX8g23Ng8HnBPgA+EjtX2KNOxdNEacfIigSbOMYO4dgOcTUE
         DG8O3/2KRhpfB/zYUmlMlq0+chf1HHdMO++tPOvlSVEW57JTMhx4WYiiA9opjpttZLyw
         X0LexUZWrV31ERveLH5Fc+mODDhdXYf1x2vIU/Ux1Kw+gjY5ZKeR7JdW3M3dAnMW/vFG
         eo9I2Q8T8juoimuGcvvbRsBYZ5LY+XOf/UtlQxRkXu3n4PHGqBX7uk071Kio/gHojSur
         89bA==
X-Forwarded-Encrypted: i=1; AL+hErFUnWV82mhg5+9jV54oc3bnfg2V7gBF1T7WVqnPF3A94jXBleJIyboctWg41TVgsaUBytM9uic=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RiOK3EjhoH3nZEQTJAUB+CBJ4EIRVUzfzP7DbuCQ6c8tqI9Nk
	q4xwjnj7/YPFp7T0zCR+yRoyvGYax/ClB3/3bJaNvMAA7X9CL2He6qIo
X-Gm-Gg: AZFdTZe9xt12zwR8ycLLaHvyaBRrifE6YJuUAV0fBfCEZ+xn2V7909/hXg7sak4YkRJ
	WI0Tw1Nh/kbKJL8/GX1aqCddX41xCwFYX3Tp1yCeaSkFM8PVYpbVPDAgAiPB+MjvPoDFW+Rc8+e
	3fEfde3kUAQyZUuoGwO3w/wJZZzbte8L+BAkppwT6cLNy1VD8o3ejCX/GFeAUTDz7F++VgsxzHt
	TbLy3ZEiBXlicOcq02QRvBekybx7/HMSOyLbYOG8JM3neJJkynHDiTU3BnwzyIsKpgSh9ZncUMK
	nD+yCPUD0uDJe90L5UcJxhPFOk0cDw9siNVCdsExVV0AdGYEHecR0rXe5X0lLfG4CtjYdrqD1a+
	K1ccYYfuKiFD4yRK7fJw3EcK1N0FTph3Q3aMvH5e1uLDFJFIiT762TOG1nrHbxTMU/Sjq2S/xnb
	QJE7SNY14Q1mlGpXGUb6jkJ6OAUS8YYQzuYTwpZBz/JLzsM1XumVFy9P9ai1awSGkdDIkphlfbg
	P3JxRO5o/faootFFoJYtk+q0GNd9/ft9huV+6+N148cYHz8Ek/YzDnVWv42BPmJzT6XsA7DMozI
	HmfxzCBWnC33YkcPlPQmQzE15Noo20UG8RTxbrlQYDnQnQrgqgCrzPlcP0RaYalSNHah9co+Zqy
	enM/ILbOB+xRh4+ULFclwL5HMMK0wmLQ=
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bb88929c63mr776333275e9.18.1796301507748;
        Thu, 03 Dec 2026 04:38:27 -0800 (PST)
Received: from 127.mynet ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f4bdsm67411805e9.9.2026.12.03.04.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:38:27 -0800 (PST)
From: Pavel Begunkov <asml.silence@gmail.com>
To: io-uring@vger.kernel.org
Cc: asml.silence@gmail.com,
	axboe@kernel.dk,
	netdev@vger.kernel.org
Subject: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
Date: Thu,  3 Dec 2026 12:38:24 +0000
Message-ID: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
X-Mailer: git-send-email 2.56.1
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

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
 io_uring/zcrx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 21e042b3ccb9..ed5e81434bd9 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
 	unsigned i, niov_size;
 	dma_addr_t dma_addr;
 
-	if (!dma_dev_need_sync(dev))
+	if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
 		return;
 	niov_size = 1U << zcrx->niov_shift;
 
@@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (pp->p.dma_dir != DMA_FROM_DEVICE)
 		return -EOPNOTSUPP;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	refcount_inc(&ifq->refs);
 	return 0;
 }
-- 
2.56.1

