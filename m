Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493245;
	b=t2ahZR0XP313iGtPalfwqqls5GaKCqMy2v58VCWS3BPjXC9SuvbllMcn9ccy/MSpwgJ4
	 RgBjtpLbcwWGC39/jL50JyY7RNcCRqITcbBIvaT/XNnr4MI3WTNgpG5MrMkhEfhaUVNv6
	 zmDoBaIpXLjc6L+La0/Q3ljzNXVQ4hCMlfs130Sid0o33LwrWvVng8PpSDXJZukDw7GCF
	 aJx4RJGNhKbElDRwaP/iA1cEdQuXdiQfoykEvBysIqyHgaeh4z589vQOxxB58OUUpzujs
	 Vy1JenppkCi+yxMTFunINk0+SPz1gIHhT+O0mF3CtS6GyEz6uar1+Yo0ipQdG3UNNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:Content-Transfer-Encoding;
	bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
	b=msmT6cEI2hEUgwirArkQVDAUQlnk+NfQItCwF3XQWzHbRlgW4ICIzMpZ4LpV5Hz9/BnG
	 RKoOcqiGwt6CKfHzj5AoJGRhdlTka6jzUfDMk6ntrjpsSxq8QpY5hlORyg7n+agLq4Zu3
	 AchesIVl0f/qEBwmV3BbLMjtzbgbAn2YSKuCYB1WtS9VsubaGO4aDj/ANszhOmKz/iUC/
	 THQIrODX8Ky+K3HQhg5H+IibdV+AWLH4d0tAowckhB7SLNQKG2BRNk286Gs1Tt0XO58Vv
	 Gh6//Up0L4/FAE1mTMOyKhcnY199+qSNKn6gwRyTF9gTJIr8QLlHAnOpaka7auMWHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3D6f0kE;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553EE606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3D6f0kE
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so304006a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493244; x=1798098044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=B3D6f0kEQcjFLuld6lA7pFiXeujTpNZmcXbNZ4T1sodVbW+qJQ25xdjQ2HOJ8gU2J2
         RYE73qUcDQD1lON5fGScVveORgNYOK1oWPSYPXa5PaQXYBDVgNEdTsH4iCAHgnfmnK1V
         X3SndfNqMTP2SmiLvXl0NzqdAKuTg0pUoC0xnv4UuA+krCohtDg82MyfdGAMkV2s5kog
         X7HdryABdfVHgK+gFi68mnZ/muhHDut7Mq87I7Z3q+gbrNaj0l7pJQlTGd36Vx3YxiHg
         oSWdr4CjIRG2AuGa5/0jWAqWAX/js0cyL7quqzYF8sh1s2CQKJso3AvlMVFCIxBTxGzG
         MfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493244; x=1798098044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=VgqbTDjR7JgPsFbksqirtBRRPem3YA73ySNdfNKgPJGuCnWsAGckDDJzidHQhpIQJS
         hhdhjfxWd8JM15B1A1EXKs9u45zUe/ZM/CdYMwWyMIooHbEPOWW97Idyix/wSKZD+KmF
         qrR/8u3AccXUPAle/mYAc0g8O7xGDghCXqBJMfKmx3O8akfRnlmXE0BdCTMTcEcy4fXF
         3UatuDuHK7oXcW0/vwsPBNlO5aE+uGKheKbxVo7AMj9WatXyk0kbdBS2bwvOOmbRt77q
         40aHSiTPaMNvH8sXHKyP5E5nVTMIazepaLIec+R3KxtuqZQ2lQeUKryNwXtLNzeX0K2f
         1Ppw==
X-Gm-Message-State: AB4q+uEnnG/eAV3HLJ723rR3qh6nQIvqAmvtF54pe8KnhM0IxMhRJEdt
	UpA7yii3flUjCy2Ime+OkRZeTC7oqaWiPTQL12plTTYZVQwao7p9sMF1
X-Gm-Gg: AZFdTZdEfT+9tuKxFnxF5+GsMXJ2Kb2oANueP8S1Yc/J5KXa5pWh4jBaT0r5CoSNAGU
	anC3udWcxRqsyfjF8SMASDO6orKRJxZj6IUmzxfMnElY/5zleT+DWxYjuPW5n4d6vahToSMkRUi
	s7xLhOMAfupWwDx+mmF2TN/ck0tvGEwWuSwSs1FWCavrj+eOxnqIZrLQOYB1MQENIoHt6rp6Wb6
	HkY1NKaQZj9Io7wQiWfeuJ9LFO/v1n+Y+SAdSQ3ceY0u2pvK7noWN6//wIkl30DCWhJFLSUCc9l
	zjb1kwQr6bnhrdIx4qWukfq9fDaY4kEc8iJIL7yx3kHDlaEui6b2ajZCEow4XmlrLddHp3KhvFt
	0L5cNiTEZ/vlf7eYRfFgUG8tiv1GP5t3GxVSvW5xlM6Tnm2UZJeP2iyTn5U3QDfpcoAckciOOS+
	S6JUueusTJ+99xW6P4sq6B7uQU4vD094YLWbgBl1X8jXlL64a/9xulaXMIvgYc6Pk5po9jksQoT
	cfmm9USESC/v6YMmmw4FEaZDN3NBhTnriOlxN90ggNZ/EJKhIfUhlDv7HOufetH1vZZ+kIDwI3u
	88D6xtznYT3IxPYF259X9COwrbrboa9oEcujGaBnyWjNvv2FyG+b78s6JHqOVY04rSs7ToRdvKb
	CUxCAWolPjzwIwLt3kjfRZbyatlqJUWLgzhBzakDhzXUL3zM=
X-Received: by 2002:a17:90b:3c44:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b96fe3ad4cmr777789a91.19.1797493244415;
        Wed, 16 Dec 2026 23:40:44 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm7269819b3a.48.2026.12.16.23.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:43 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Trevor Gross <tmgross@umich.edu>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] net: phy: qt2025: request firmware before starting the MCU
Date: Thu, 17 Dec 2026 15:40:28 +0800
Message-ID: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-978e25cf7392
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

probe() starts the 8051 boot ROM before requesting and checking the
firmware image. A missing image or an image larger than the 24 KiB program
memory therefore leaves the micro-controller running after probe fails.

Request and validate the image before the first register write. The
successful initialization sequence is unchanged, while these firmware
errors leave the hardware untouched.

Fixes: fd3eaad826da ("net: phy: add Applied Micro QT2025 PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/net/phy/qt2025.o. A source-order check
confirmed that firmware requests and size validation precede the first
MDIO write. The exported patch email passes git am --whitespace=error
on a clean v7.4-rc5 base.
---
 drivers/net/phy/qt2025.rs | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/qt2025.rs b/drivers/net/phy/qt2025.rs
index 470d89a0ac00..8bee36c31f87 100644
--- a/drivers/net/phy/qt2025.rs
+++ b/drivers/net/phy/qt2025.rs
@@ -48,6 +48,14 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
             return Err(code::ENODEV);
         }
 
+        // Request the firmware before touching the micro-controller. If the image is
+        // missing or too large, probe fails without leaving the 8051 running from its
+        // boot ROM with an incomplete configuration.
+        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
+        if fw.data().len() > SZ_16K + SZ_8K {
+            return Err(code::EFBIG);
+        }
+
         // `MICRO_RESETN`: hold the micro-controller in reset while configuring.
         dev.write(C45::new(Mmd::PMAPMD, 0xc300), 0x0000)?;
         // `SREFCLK_FREQ`: configure clock frequency of the micro-controller.
@@ -70,11 +78,6 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
         // The micro-controller will start running from the boot ROM.
         dev.write(C45::new(Mmd::PCS, 0xe854), 0x00c0)?;
 
-        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
-        if fw.data().len() > SZ_16K + SZ_8K {
-            return Err(code::EFBIG);
-        }
-
         // The 24kB of program memory space is accessible by MDIO.
         // The first 16kB of memory is located in the address range 3.8000h - 3.BFFFh.
         // The next 8kB of memory is located at 4.8000h - 4.9FFFh.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-978e25cf7392

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

