Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818083;
	b=DMB+N+oeiaiMZMKyIYCU2ngYbfiEoNwglX7K9MfgIu5u/cPjaYMjCbHL8X69F4eIdHw5
	 XZ1wVg+dzQpaTRyWBQyHzOjN6qiAk0QHSVk1jS4jaF5SxMiF0b236emuG9wCKF5oXg4u2
	 04DR/0sGKaUlXxrTuAWbLKXBhOcOTmT/cAMomaSIEm6a4lsO7pD6hjP3MiQjaPxy8w72r
	 JgBUABR+5WNU7pQsS8agCz/q3/o5fQiRI1j31sYXTEkr8pa4QVFN6EJ+HvmXKS9ImegCU
	 Lg/YDIz1W6/YT7FA5rrGF3EtUQHyiG30xHgsGBrhLLTs3AKg45I42kQIUZR0KHLZCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
	b=MSTTFjjSPDYOymO55XVlPjXMokdFYcHRDINh8LYAaJiYweqfW45xABOubnXadaZ1hD2P
	 dgEEnF/lS0jT8TXnr+904rS6b5eGEyrbhL7lIPTExa3N6rSDfDmtyg0QGCbhc/F18SVox
	 FpOB7/GEOu0ksSaeXbCSyESZ/4YEFbSatfDAQvMQDZCZGO4u5K5fPrYsaiiUUEpZYzHsR
	 auspEX5Xv6h7WRVUwkvkit6xQr24M5iPD/i9KbhvY8MiiNo+HOCNQgETBUTOFCt8crcfL
	 /+z1oQ5Y4Mds2fjYi41k7Lbi7zpuwPuUAJwmvSN9iC5PClJn8lWlEFRBb69LOVWuBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBCComCZ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC49606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 15:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBCComCZ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5152404f8f.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 07:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818081; x=1799422881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
        b=OBCComCZoTTdQb8VXukrDZ72Dcw+YT8ROhwkc6TE/F3OM1NaZ9da9t9ZjSpFKKRwzZ
         pZw4Zot1olZv9Kx8Q32iqPF6LJbSA8Pc+5YUnWTRjc62bDFXMLXDY8cB+D5T9zapua7K
         eU1fmZ6gYyS6tuay1pVfgK3rFKE0AsZzQ4BC0YW3hYwNaze6V/xjvzrbtvFEb2Zc/wOi
         Djxb7vZmFLxyT3QOtYsd4uTiAaBU1lpihj24+dqoYVELD5OxsbJ9ZOeyx6869OPRE5CX
         bCCBr1j+ddOPOexEVL/uLgkK5+ZYyAdu7jSclrw/QNo9VrbP5F6HQsRHcks3eeVDQ2W/
         JLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818081; x=1799422881;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
        b=1rRHrHpheycBt/+E51wJ0uHhyAdjW7GvUjD7kXZ75ek1SL83EIvgod5ejAnnOArzYd
         Kp4MggVyiGbq40eFJp3CyfWGeAkwG/j9Qj9wE7ersiu4Fw2097DaIuomsL9a9RJERGjA
         aAo+kYr2TH7pHx1foQXOGu7P9llMyF0Il+kyZrRy0w76BqsNL9nOQIF21qfCZCVF4EhQ
         vcxYOr3oL6mGQV+uU7nc0pqK/SVMMqggPSl6YUKD5dgEDT9vhl+PKQ6AW/LcbDBSjY0M
         Hhmh2sB+VcKodLSSIYMND+lKKwQFH3cO3hHIX5niZLM2O4Ero72v4wsQ1PqocChANXf4
         gYMg==
X-Forwarded-Encrypted: i=1; AL+hErEoZXFfCZ3BuUe7QfOM/Q9nge1T2rBAa5A4azgplMZG0AEV014MNFPmFLSeIse+aflbT3TG5gU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/TIMdJk6cxUeDc3NNwwYq4k4mQy8pqRGEdOzTv67IAeyTHpCd
	LsCMIc2nvia9Ts6h6y5DfF94mi6qOYa96uNzXrfg9F4lZBDnfSfQcRY+
X-Gm-Gg: AZFdTZdouDfipXmEqfkfhwds4aQwWJAWDR1TogonLmzUqnr/Mpvwd9FVYnqEi4GeqIA
	LCEIhPE/eO+dSVuRBZ6FLMA3VBEmoD4/82jSuwTpQ80GtEoSYrl7k6g5o/MHBPrwkd6YUBwoYKR
	9FKZKa6kBeEn0lGtxYIC/FS/f3zQnfb2S84DVNvjWpmMnknIHnRzdH0dYJgTPB9MdqRRFJZNHLS
	N+VLoHJ3UVvjZlN1/1AwIkmlCbFSyZLnXnZLBUC8sJADEd+D/3Kd9RLQdBHfG/WXyv/jOpRpC64
	313xExL397jZcnnLswHVPaUx0jthYiyJLvJCyBP/Z3xpZ5QvoqeN8x7vWC3tPbHZeIk3HkOqpdK
	fsRs20jBNFGfPPFiBEDFz9YgIYKDRYVeUBXsftfwp2IC7zb+tksPhTBgFTIf4Wx/I9WWeeSzU3k
	WOYwHotqdDa4yb9fsWiz694R5YulCmYWM+ZUSjFVF/PiFDIjHXpyGF0kvVKDP/9aMaKt7hOPLlB
	pUVCnTyXwIiPuZ+xtKiL0DHNg7f4EwcdG9vEDaSgArU4Q6Ymh4guMlGf+ilo6GGu/YnITROkiSF
	Mi1IU6hEw7NG1vwgtnQb31zZlkwRGtWzTEtPemg6BH2fsWxihww/ZQYPsrIMa4XnpaiyXA==
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr409578695e9.27.1798818081318;
        Fri, 01 Jan 2027 07:41:21 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:41:21 -0800 (PST)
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
	Shannon Nelson <sln@onemain.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Raed Salem <raeds@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH  v2 0/2] ixgbe: fix VF IPsec requests
Date: Fri,  1 Jan 2027 18:28:27 +0300
Message-ID: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Two fixes for the IPsec requests that ixgbe VFs send to the PF. Patch 1
fixes a NULL pointer dereference that a trusted VF can trigger. Patch 2
makes adding an SA work again, which always fails since the offload type is
checked.

Do not have the hardware. Both were tested in QEMU by calling the driver
functions on memory instead of registers.

Changes in v2:
- Patch 1: check at the top of the functions
- Patch 2: new, found while looking at the other users of adapter->ipsec

  ixgbe: do not handle VF IPsec requests without IPsec support
  ixgbe: set the offload type of SAs added by a VF

