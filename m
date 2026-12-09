Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810180;
	b=0Mu4AslU7MBGdU/O6zLvX93bNCP4NDSeY/YctnC6b5tMQ0bwdGxoBWzGjH5adrSXGPlg
	 gjqQ85VDE4yAR1b9E7Ba0KHKro32gwDngupKFL3FQRVVPOAuEVu2MzkFr4yb9amZq6du7
	 o4M19AEJOWsRgjh7FOEAK/6uN+686tMxNz1rRrNt34wOkjFVmMZ3JXh87coRcRqPP6eu5
	 6kTzIdHdxCGwKpUA4hCvGJ3m+FlxqZfy1d4NudmyKolSjDVBPXUbVKAyxW79L7cPSpnc4
	 Rl2sPXHCOn4UAjjfSC+C5TDqcVLpb+coJA9MCTKrSTkvVlH7q0uzgPUXoKIuXhf68KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkO8hnFpUzEyVhQE2eZe+HaKF+xrRJn6gNTXrjCj12w=;
	b=FQR++1k7rcDDaI5vT7DjhxqmQom6ZqjecnLBqc0ijAQBXcPoJ1xT//zFCO8rtNcNHvri
	 F7AtTk3asa7t84kSw56QpkxDAL3NP0akJg4pZvrCzN0O31vqWJ+S2Mi0cmh8BcPJA6ATt
	 jV72Knma1LtbuX4LfNgay4PBKwAtyWqht0GKmwXT+cVGoS9kJZbOeQTosYlubO7Yk0wTE
	 rHa+yxWQoE0CtpCH7CBt7zcj3jyDWMGWecjBdcsS9d7w41LbdzV055ftnRfvFj/7TMzKU
	 uhNuJnEBG5BUMp5wugHM/GHG0ZEGYqxwzR2VQY7wE+xUDoBwHxqamsfub9kHvpn0MAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ8Cszh3;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C6E606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C6E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ8Cszh3
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-386c336eab8so1958867eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810179; x=1797414979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkO8hnFpUzEyVhQE2eZe+HaKF+xrRJn6gNTXrjCj12w=;
        b=iQ8Cszh34r/mq3Yzc28u8vjEjUT3fwykpgwj8Fv5QatMNFaQc/VQvQkmjdLnCTYSiz
         ou6LrHcl9Tn5e8tNAOltbTQ2U8gj5MQtM3Yaslh/oiENOjz8TEUml4ZilsFiMq9GlDS5
         ovB9CmGpLc+iKpuPISNcgK5O9A2wduri+MemB6DlJtvuMuUbRJp7Ifq5uoGIt1L/LGmX
         vPi/4Q1MidxqXsFqjmxQo5LvjWw4hcSgXFyCnM15TapiuDEkytHrwyfa69zAqbI3qV1q
         /8uLtVzF6JZ6GqkADcaJASdguadZ+xTa4FC7hYKUTO3s1NvE9XfatmDuE5xX7JikhzXa
         rCFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810179; x=1797414979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkO8hnFpUzEyVhQE2eZe+HaKF+xrRJn6gNTXrjCj12w=;
        b=bzoSgihSX9x4v8oaSzrRgmrgj983JMmoki2QHUAjnzOWxszM9puD15tQZOAmlfhSGj
         ZJ1P/vuEFXVGOeLffWv1P6fMJojIZwkEZgSiloTEmbH1fEMlEFhwp2BZzkNZra0/P07y
         Nisycn9nH1WXux5/19nuYBHsPQevr4X76FFxuYHfage3mPg+A/sczR5/G9orXf3WRnRf
         I4ubmQw37ZPQH6NcGA9I5Cv/f97yRMltT9VSejecDxJ2Ws8iv2MJDqngmd+J9w5Qp1Ii
         ZlBtuiH4Hspo4+8NzXufmk+z8wyBR8oyLAw2kbcpzgIVlvFIRbQBev13uDJCv/VARfZy
         wbhw==
X-Forwarded-Encrypted: i=1; AL+hErEVDo8FMaXFCaW5vaoxdiCUCMgYZmH4rM0+piWqwhPnZkaohXixwuUHEvL37eZukv1EQPJcRRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPTR6vwHg0oa3fuzECcMCIajMzOvVW3U9Q4JWuUGK5w57RRJkG
	ImOWukJJQqO4r7FdM0IWYUKNKGzRkk+AU9M3Ycw/pZ/p6aAZb2TOWp0=
X-Gm-Gg: AZFdTZdvPhTfH+Ta2JLzvaHNlkZ8rBNTX7KJcyZ7aWR3T6EvGX4d3eV5sYPGSoJAHAf
	sN44uSFV1WpcvoM1ICGBiHfaHGJMTX0Qa6dByOs2bBNpJ3NyHNluLjD27kqiYByOJt65ETXqHc1
	+OAYm+vPzdALYbrhkMLt11YztwQNDUbdVzCRFYFlcyZpBfpAXhRNMCppb2c5yG3B64Z+p8xz8Ha
	7QPG0XhhkWG8Xzbgu6yUd+k4LcXkhocOkMTSRu8Ntf1Uc/rb6p24MGd8WtG22e14BgzzCWirSOc
	gwxoW7vb98K9ID0BxXUuCbExEakW9PHl+uTdnjIrJG+iWw9Zxve1Dq+IVDgFFUTnbuzRDPEitO6
	9K9HK9lEz3A29XpPZAc0ATzB+2XJMwtJhrdaHjW1KHpmYysCT2RCXO2J9HUUMwUqRnlybfAqYFq
	LZ5R1vp6/TGYyIOaS77GqtM5JaxuDtdBaWiUuACCsKprMrb8dgAQ8IicHmwc4tNswTg5l3Wvo4a
	wZYzUDH4Nk4Lp+P/FbZyH2c8vWR7599db+3MnqiPjrPXnC1i1Rz/lPImO6jhPzwea4K5/gYV2I5
	FFp1liZxKn00NPq19RK+mWU8
X-Received: by 2002:a05:693c:65cd:b0:386:ac78:a2c4 with SMTP id 5a478bee46e88-389abfeabddmr5295827eec.17.1796810179009;
        Wed, 09 Dec 2026 01:56:19 -0800 (PST)
Received: from localhost ([2a09:bac5:3b22:1a8c::2a5:3a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm6861519eec.11.2026.12.09.01.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:56:18 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 0/2] net: ipa: fix BYE handling in the QMI server
Date: Wed,  9 Dec 2026 15:23:04 +0530
Message-ID: <20261209095540.13069-1-muralikrishna2444b@gmail.com>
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
Content-Transfer-Encoding: 8bit

ipa_server_bye() resets the AP/modem QMI handshake state on every BYE
it gets. Patch 1 ignores a BYE that arrives before the modem's QMI
service has been seen, when it can't be tied to the modem. Patch 2
ignores a BYE for any node other than the modem's.

Both are build-tested only; I have no IPA hardware.

The server and client handles run on separate workqueues and nothing
locks modem_sq or the handshake flags between them. Patch 1 orders
sq_family after sq_node, which is all these patches rely on. The
memset() in ipa_server_bye() can still race with the client side, as
before this series; if a lock across both handles is wanted for that,
I can send it as a separate patch.

v2:
- Split in two, as Alex suggested: return early while modem_sq is not
  filled in, then return early for a BYE from another node
- Set sq_family last with smp_store_release() and read it with
  smp_load_acquire() (Sashiko review)
- Shorter description for patch 2, naming the state that is reset

v1: https://lore.kernel.org/20261207034316.310232-1-muralikrishna2444b@gmail.com

Murali Krishna (2):
  net: ipa: ignore BYE before the modem's QMI service is known
  net: ipa: ignore BYE for nodes other than the modem's

 drivers/net/ipa/ipa_qmi.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)


base-commit: c1c39137dcc3134010566ff29a81c93124efa539
-- 
2.43.0

