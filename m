Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604723;
	b=b49bQ9+NV9rDrqJiCkU6kLPaOqQSwfpX8fg7fXFLIEvo00WItfI098nyuJR4mzN/6TbV
	 75oV56Cw6+C1SlIhFRtmQLj2Gae8fF0ALQ7KqnioxBLoDu3+NYsiRueQPPF8+BfHwuU1D
	 oDHtngI8f+cA4LXu3s7hVY1gKeseaTkRbchYwHSaGwFGKEPHZgkQMStzO2VCiAScFBuKE
	 PSTSwMmAriOjXz5bjSXu+a3BTYuCIpxei4jygngS4qb+nduBdKdknG8Sk6sdPVPYmZur0
	 4xUJXhxdPE6j44x1SWcaG4vYTszK9JInnVzgFR/2IyBBFHl56yW3hDGEdWgLCX/rQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
	b=pOCsN49XccJiDaPWGiESqyu2RGxykwU26m8wky7/f8Nc8kW3umaj+G2UftUA6IU/1sm/
	 8LHLL92nNxywkXBmbrUqd0AJQ5pQSriWizLsTQg9+iSldo8DpDx6VcGvLiD+dLNp5jF4U
	 3HKsN4FcLFRKN9+SdCUe6oZh9yJSIwobuywOOgP4BXdBX2W2WdDOBc8o9ejbMkD121i9u
	 PORK/G3abBHQzVnTKjr4E/Is6u6554AFDynnBlLkqRF+u4jpciUcVlwG+DislsdJQ01vm
	 HHiea5htZ/bErJPHHEgQp30gtJoojYTip431a3TRWhaAKDj3ffCF//nEg+MR8yWL+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DSa9/J47";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0814D606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 00:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0814D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSa9/J47
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3339625c88.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 16:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604722; x=1797209522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=DSa9/J47JNUxwu/yphmVXAj+IX7T712BSWGhA5+rZ17+AX1vWzX57jv04af8gr2GJo
         J01cxw5X+qybEvCtlRfE8TobS1iv5p9MNnPsGCM+eDiShpx5hqA0c2IZbQt3urxT1Tuy
         aCZy0LZr2yiYS+TOhW7BNBZWVNAR2+aifsWW/th/UEEPH6po5OCARhlEoQEjPC1zNXx3
         7n5+rgwrO93zN9T5vOZ0tEiPXVB4QQAClio29f7cWPMQxxorNMTYVO1TuLGceEZAlAk0
         g2GovHJMiar9+10cw835kEFp7Pw0forknaxD/72gNjN+QOqoYRUVTdGwQOQwz1x6RBgG
         7hFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604722; x=1797209522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=yfVrhQjQCbHsuUavRL4IIFhMpgew+e9PoUW5wi6vFuB69Fi9lAj/wvWitw47R1kBiw
         jAhVsczrNXYgtzCe+I6bqnnJouNM+mxwkRfo/6Dle94KZRD2sf0MdVyTPj+13Ku+2/bD
         6sThRxCjkbq9ReGvGqVv/WQoZtcT+VI+I49CPNtwaBm837eXnKWiKgl1Jq9ZUC5AQz/0
         YjiNdR+Mj76qpHk7h0zO7nnyUhy8JOefO/HBQwWK1aN6wbF0uw/1WeHEz0L89/e0O7n6
         p0Hy3ze1UqfaaL8C/Cp4zLbNZEikIYaY1AvVvAUod3rZUl1jsgam+rlc8McRKc6IKUvc
         6AoQ==
X-Forwarded-Encrypted: i=1; AL+hErFA2Ti5UmSXhrnYJ1JXB/nrgXmjaOkdZAN1A4UdRpZR82r2vSwqA5LaD0GnCSgyCWsatcckzYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kux9/e+lvYXvCgiIKnWnTRzLlXw6MGofnGkI1ZIufN2x6lP8v
	rk2TkCy9qxit02mMJcWMdl8Bsw9YPPuIZrTCGQlC7+zllBPFn+goZVKv
X-Gm-Gg: AZFdTZcJs9khj7w0iKawMSUmQ6uInaUPdaEY3/3O/gZDu/4j9x0W+CaichRtuLv08sB
	IyIT2wfUt23E8YVZgvEflevFsYfXmAlncQfyM8NnN4uXLi/8d5bndz2BIxyHetutUHGaQVm3Zu6
	Kkr8B4OtBU97xuLwr20sea+uMaYzmApxD9oTsOQiIeovJJPgzsIdSSMGYCcrBvHVh1bIpZH5JxJ
	eD/M9U4SJPkeMM+ulse3jQbkv+QOEVxVCpcE1Fif3ZdDppCTIwiJb8NyHmfSZFtwL3yaAhTgANK
	Ex9WaL0efGkKbb293AXxBC/cBwp5Nro9VoiG3FPXwVyIM5wLnGBwbzKMnBOsQKNIRKZ1qx+NTip
	Obnfm3SYN/shHgH29mRioSkKM/8BXCipS4FevsMqmxrwp0HLCYX/+v2mPrlcTkvEhRJvN+/uo4m
	sXg7W+Ru+mcCgmal8Yl5pPJBWYlvTwgihz8IbQjiF/KBlp4erMad6TSbzHmRo145yuo3Hna8tUq
	DV2ilZe+4bDQpIUzaT7bCuAIrYDdqMbsvaZPlzQqxfVmsjDrQtUOs8OsNBpMum9x2wr9Nhn5nRU
	eiKp/pIH5mQ0VVXvFKgUcrYEsVQVuiQmOXtSAt8wGFJvwYRuOZ7sS4sG12eP8ScIWQ==
X-Received: by 2002:a05:7022:150a:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5d7139cc3mr11277340c88.25.1796604721961;
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm30595600c88.4.2026.12.06.16.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Mon,  7 Dec 2026 00:51:57 +0000
Message-ID: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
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

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested in a QEMU VM without a vIOMMU, with an emulated e1000e. The NIC
has no memory provider support, so an area that passes the area checks
fails later, with -EOPNOTSUPP, when the queue is opened. 1MB areas,
both user memory in a 2MB huge page and a udmabuf made from a hugetlb
memfd:

  area offset  rx_buf_len  before        after
  0            128K        -EOPNOTSUPP   -EOPNOTSUPP
  64K          128K        -EOPNOTSUPP   -ERANGE
  4K           128K        -EOPNOTSUPP   -ERANGE
  64K          64K         -EOPNOTSUPP   -EOPNOTSUPP

I don't have mlx5 hardware to show what the NIC does with a misaligned
page.

 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 9ee53a458dbf..48007b88f794 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

