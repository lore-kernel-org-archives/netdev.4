Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526328;
	b=a8ZXpSAfCU3E1e515iDdFm2TZpygJ07DaDdv2miAxQbJmMVs2ybvK6GqzjZavDFUtWrs
	 +OoCWzXlL8M5YE6IC6sXnaFzzyETTFr8eSuv2YhxacOjtTjFsaNeO3LE08BUGKGnRJazr
	 jWhenCI0vd4XR5PF8RjNSYSGW3PgNHlodmSknYiii1gsn1IVKSjOw0VzIsfwAikM4fJeU
	 OwCI+xSRZO2ymltj5xq3uw+e69Yf1fA9BpN3BAXfy5WlAgCWt7pz2aFYr+y4ZYPKX+TPS
	 aghAemG9/5TdX82SyfOA6ArOguCDKJhqYmvpkVaojUTVkpIHtiK2VVfYzFhEsZ7XWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
	b=UKJrqJ9OiYWqQVhQR05cTXNwxNJvVTzfImzd5ndnTLMp7pjaKO5vWbKugwz+CPEka0bV
	 8i6KXZW+JXNwbVXzJg9CLvRI7W2ye1iKwylrg7SbJtMn4tldpUoZcPw4OKrsXxUwDnIce
	 6iVJC7rV3GpU+0Eci8X2PrW1nUruff5ZndnbwIp8jfo8KytCPdC/9sFrt8uF8AKc0EmEJ
	 4/KLqfvl/GOMTIqsx9Q70jzxiuZA33x+otcbU61aTY4zjsBtXwjwxduDlip1+ulgqduKd
	 Hjs9VIxkkIb9oU7PpJX14AObWSnYxb0E1Lrf1TJ3sQke5YdUIU6WoK+V+ztvuHpNT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsI3T18O;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4D8606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 03:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsI3T18O
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so3068894eec.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 19:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526327; x=1797131127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
        b=ZsI3T18OLh4B5L1rpNjX3dPwxWxg28IYeK3IzxdUAWZhBDs9LeEV3nilexc3ZhHxBv
         fxyixlIwrMW3YyGLJqgTFIN9CgViW9sSXiPz5zV4w2Cj/hG9u87IdL2AjNorXf/Tndd0
         AeAF4B91JOwBwL4E8TuIgTcQNqiOm2WnHwT1wLPzVn61xss3aWmCuz0tB3niOipDiZQn
         NYAL+Ngs5Dr6okm9TNrUJKuWWEq/TBzn5kVmI7KWeFni+wFbFTvy8JOXRhTm+L5Yo2/O
         QrrbHdOogN2VmZk3Q1q0T8CbZVE80KbWnkbXW6rZlSAZeuSuScZJwz7dHI7Ku5/5NdU2
         +TLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526327; x=1797131127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
        b=PsAr5A3n9xgz3OgGtJ8x/mv89aPiKQgb62S41vWWnTFsPWpiYN2MwEofVBRClWFeB9
         YXCDp0VN+Ck6ImH2LikILpmOpaI6C8jqZcD9Ad9bbZB/NynHWssnk45sEPsZkuf6O53y
         jDrMZr0ak0GXIjn8ExdeeOjFa1VYZ2Rt7IlVfiXEsjGILH7HnGomf6WBp4usplyErJIc
         l15yo0ECfWOai/qupOAXKM04M9KxfEPE58veDR/2YHEdc7QDYCQ01OVi51ZikIilY9Fi
         ziTxa191XY1yPN9qDKuX6Vmi2DCXQG8+0HTVpcqZHJppY+smPeiXK7UchhkFTrIdr9W8
         U8VQ==
X-Gm-Message-State: AB4q+uFm/CAswwDDUX+GEgaY9JsdgVRnIcj+es49bo2P8zCgIaH2wVQg
	UuuIw5pGnyhPxMX7gDkU/eq/oe0SejSY4mljCFGAC3+6iW2eufrgwB5o
X-Gm-Gg: AZFdTZdcOIQwDAlLrddCH+F3mu+l1pRrW69OUXMezGaPBAbzm+cYr1wGznlKb0ZEGCT
	Nohczj2evUWVmspvIiDi3w8A/ggl5ZXE+D3A9P0lcyVUE/oZN0Qz+HHrqy61aP+NPSEfVpgWMSN
	yMAmO12EFgqOWniY3S5x/xxrNN5emYrN+OoVAZlbI445snRTeWGMYjhFXDSfmb57dQ8mr5ASEzv
	6NKCkVCFYb1vbOiobIg3bWtr7+pdqvsv9DMr4wpeplaX//do0JYd7T4KvSf23NZTN1j1+d/emSy
	D9f+p3pAgiuDRYOY5ef+/VqnAvFIt81Z9YrK1Rome/oRtgjLN7P51grxov467M88OlgNU+dnHdM
	n2rVP2XaGBnChWiVfJuYMXD7YYp86SsN4v7R94xfD4rQDyiJsfbmPCnne0hsh7sixSa7p471f/3
	xqXU+eQ8BjP2TSqOdb6NUdNaKnKaG2o4b1XAO5B2omSCRcYAvO3NJRvFLL2xL6n2PehSLmcXdeT
	wRH+sDamr/Sw/7LFvBog1uGNWj3z8vUPFqSMpdIo/88P/c+y8b+zKTrYY3x/1czgSLhv0pvlo9b
	7WZs8r6QzqWo1hVorAviUJRGT39ZOJui74XAkybBqDAgNVE=
X-Received: by 2002:a05:693c:4153:10b0:389:147a:fc4d with SMTP id 5a478bee46e88-389147b0693mr859771eec.39.1796526327266;
        Sat, 05 Dec 2026 19:05:27 -0800 (PST)
Received: from dell (180-92-19-142.tlp.ne.jp. [180.92.19.142])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm27883658eec.14.2026.12.05.19.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:05:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: mvpp2: clear rxq->descs after dma_free_coherent() on init failure
Date: Sun,  6 Dec 2026 11:05:18 +0800
Message-ID: <20261206030518.2273300-1-0xbeac@gmail.com>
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

In mvpp2_rxq_init(), if xdp_rxq_info_reg() or
xdp_rxq_info_reg_mem_model() fails after dma_alloc_coherent() has
succeeded, the err_free_dma unwind path calls dma_free_coherent() for
rxq->descs without resetting rxq->descs to NULL or rxq->descs_dma to 0.

On error return from mvpp2_rxq_init(), mvpp2_setup_rxqs() jumps to
err_cleanup and calls mvpp2_cleanup_rxqs() -> mvpp2_rxq_deinit(). Because
rxq->descs is still non-NULL on the failing queue, mvpp2_rxq_deinit()
invokes dma_free_coherent() a second time on the already-freed DMA
allocation:

  DMA-API: platform mvpp2_repro: device driver tries to free DMA memory it has not allocated [size=512 bytes]
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   dma_free_attrs
   mvpp2_cleanup_rxqs
   mvpp2_setup_rxqs

Clear rxq->descs and rxq->descs_dma after freeing them on the error path
of mvpp2_rxq_init() so subsequent cleanup in mvpp2_rxq_deinit() skips the
already-freed descriptor ring.

Fixes: b27db2274ba8 ("mvpp2: use page_pool allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/marvell/mvpp2/mvpp2_main.o with W=1 on
x86_64 (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64
KASAN + DMA-API debug QEMU guest via mvpp2_setup_rxqs() failing XDP
memory model registration followed by mvpp2_cleanup_rxqs(): before this
fix, DMA-API reports freeing unallocated DMA memory in
mvpp2_cleanup_rxqs(); after this fix, 10/10 iterations unwind cleanly
with rxq->descs == NULL and 0 DMA-API, KASAN, BUG, or WARNING
diagnostics.

 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9a..1dfefd355 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -3021,6 +3021,8 @@ static int mvpp2_rxq_init(struct mvpp2_port *port,
 	dma_free_coherent(port->dev->dev.parent,
 			  rxq->size * MVPP2_DESC_ALIGNED_SIZE,
 			  rxq->descs, rxq->descs_dma);
+	rxq->descs = NULL;
+	rxq->descs_dma = 0;
 	return err;
 }
 
-- 
2.53.0
