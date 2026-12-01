Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138427;
	b=JXeEXQ1qpgj2KYgm7MsqXbqKDMhoNmNLHm3uhmVGhXJVvQEamLGxe04ouZ+6bi2Qo9rT
	 miRSFIRDrIj8SMDKocehDIM7+Oa97d4GutKsESl8HN0JmmRuZp+Xp+B3SxYZGckQWaFq5
	 HyCA9dmTmcM0InCS8cw1cVQQI9DpBZJiHOK9or9NKBBPCJEZgYSmBCBB7KS1JY1BfdKeB
	 B04mnueULlB+ZBQPZazmMgiOu7xuHu+YKM1H4UwQ+ahAnuhLAuBOLg1s74UvRasE2kRMn
	 OzHHv11EAi1i+3alfOrmvuya6EfneNV4BEnViwv2AFvTPjVbPMhwHjEk8So9uv6nK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
	b=NV6q+R2LuMhmrEGlb+18MZAePdBkcraYPuNjEsyoIP8uKaVP3Unz2PRcvMdzzKSWZmXx
	 zmw9Yuuk0Lq8+LQLelvXYyfL04xlUAowI3+X6dOqsr3AfzFdGmh89EUsTDSReDmfDvVjM
	 QMK/Mqo9IbJlv/Baib6LICXYmoJlgR5QGfGCfJOVNLiAVkYCFeFhxchyiLayWqj+sqCwf
	 RpixzyE8nTt0FDMt0fqcBGgrxxIlk23qKhjIbIymlMoUzgAhUaTyGcorp1cpk7j9jZaII
	 R817hHRbK2yUDXIa5brawWc9s5qO5A8cIeLzyDpFwa9BC+7byZdXSXnLv0qFDwIzNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B029E606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 15:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B029E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5509979f8f.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 07:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138425; x=1796743225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=Gs1vSiO6Jhh4Pvi33jHwyot17uyhVIIiGpr3il479LOuT/+UGI8bVOad8qCFqk3vS3
         ieGl06BbpNVx7ctYG5FSm1hTOMPwb8geIxaMA54DMQgWhv2L8MFy3NQcwT860rjmyL3p
         sG89EJcCG4cK3BzBt5NsoiO9rY69jq4fc1z2uXdNNAKjP0y7Y3AM5V5qRyVonPIt2OcX
         DF9NY+Sq8GtYtAvu6zOUF+gJdeq9d05tBad31XsxFq5D7st/OgAcpuXa7jFRl3iLqZq0
         Z5yEtPXUv7M/751kuitzqr/Lc3bkhGxeyJvERBPMlEZIPPB70rZOCfh+1hwtq7lwCEC5
         1vUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138425; x=1796743225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=u2bAnlUCzBSEc2rG1pMh3DcmVcrQ+yDHYMzokyYciu4zu36nsVP0QTDWVa2MJQ/nrk
         Aoy97Pdu3jYzCykCuL5gFFV+YfziyQEtqPwuMnARb2FjLT4pHY1HVEWvWJPcLL08pLQM
         wSUMRwalKsQinh7R78bNErptUeCf5RoPrVXV01iVEF6tqlKHrYsE1gcVf7S0XKEAu6Se
         EA2mOySg8WQFcDMWGimc+B67e+W7Wbs5clxCH/d+ZEzW5OPh4NEY25rcwYi2GdA4zdGC
         8a8E+5+8+Huqo8LsyvO4K46v1XW6wk6D03wFZsF0oq6F/EAUJ4O6jBvibtgqaP8Qf7Ba
         X8lw==
X-Forwarded-Encrypted: i=1; AL+hErHEBj94B0/7iMBC5IoKhk1YKzdEbiv4BEg873pag6w73k3+D5BbiOE8h3OBDbGj+WViQ6qhPIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SQ2iEdWVOkdmkS7/oK7TJy+jASDeBE7L0ZAw2lp5gNnIhl+ob
	Kpju8mulflWoCNgQcKMyvGZN6YxPha9UaAR476CI24Vw1yqYuCgG4nbG
X-Gm-Gg: AZFdTZeCdrhuZAonNI2zF6yKALND8y5KEynY3idrXMPiKqbYqlbV8OCYwRXG2C6SdvZ
	O+9on1+bmXlcE5SEySnUB3PK0daqhAQaCVjS5HPOS/T1JSDDQetO+GfPwU7hRn/0xkkIqIIpoJi
	VtJAF+afzOiTYtpwNS00paVIKhnv9UWrMi/eihZeMrmLLY29tEjaA57uVRXQC5V1t/QTaEUUPy6
	6N6ouslR2zjU9aGeoVqEh/SAbdQaJvxlFXt7gfZ/aqVdg1/3k7WhSpZeXuQD89WAbRtAb0yGhFc
	vUvav9yl29OtNDYwFrMWOyiD/ZWrL5hhJ8jhCFIdMdQDn8PFAeXHPc9bqEUVKEwtoLMlD59w/zu
	8AYR9ooPii96xfYItN7FaSFznnkw9O8bHazJg7YYgukVErpotcwbbbzh4Go2lfLHDpRljjacOH5
	U2jt65PizcvhWPDEdiJoBN7TlI7R93PgvatrnXRIkU8F9SlP9ambF0gkDDCPfih4ORYxrsVzl8g
	hEOZhT6lqgMT7k8ghMzi8vN5YVp02xAU5Vwf2PnMXbIhLCRrIDolfFvfAOvuFinoLPriGHKkagb
	mDvbR4xpEd1EyCDrD5AoNN9OW5JgoqIxeI5EnrR5PeRp/pWPz2mqnJaHeCxv
X-Received: by 2002:a05:6000:460e:b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4abb3b42a90mr68944935f8f.20.1796138425029;
        Tue, 01 Dec 2026 07:20:25 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm69361806f8f.0.2026.12.01.07.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:24 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	QCA ath9k Development <ath9k-devel@qca.qualcomm.com>,
	Kalle Valo <kvalo@codeaurora.org>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sujith Manoharan <c_manoha@qca.qualcomm.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 5.10] wifi: ath9k: delete channel-context timers on deinit
Date: Tue,  1 Dec 2026 18:20:18 +0300
Message-ID: <20261201152020.521809-1-alexevgmart@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Rosen Penev <rosenp@gmail.com>

commit 81394dfb9a7905472957628b560ae894eae3a30f upstream.

ath9k_deinit_channel_context() cancels chanctx_work but does not delete
the offchannel and sched timers set up by ath9k_init_channel_context().
If either timer fires after deinit (e.g. during driver unload or
suspend), it accesses sc->sc_ah which may already be freed by
ath9k_hw_deinit(), causing a use-after-free.

Delete both timers with timer_shutdown_sync() before cancelling the work
item.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Cc: stable@vger.kernel.org # v6.2+
Fixes: 705d0bf83dbe ("ath9k: Add a routine for initializing channel contexts")
Link: https://patch.msgid.link/20260911213144.130192-1-rosenp@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for COMMIT_81394dfb
 drivers/net/wireless/ath/ath9k/channel.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index 31b7921bf34f..d05565ac480d 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1368,6 +1368,8 @@ void ath9k_init_channel_context(struct ath_softc *sc)
 
 void ath9k_deinit_channel_context(struct ath_softc *sc)
 {
+	del_timer_sync(&sc->sched.timer);
+	del_timer_sync(&sc->offchannel.timer);
 	cancel_work_sync(&sc->chanctx_work);
 }
 
-- 
2.43.0
