Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955106;
	b=cz7jLU62SMO677SfGENKtEDrad6SdAGy1LjMr8uZ1xlLHOTeEac3Aj4TQGIwc+g+Pvdc
	 yGyraoX8ieQVqKhPg4lAb0mp97fL9o3Z3GwXxPV+KS9YRdEXS+hJz48nlVfAqDreInj8E
	 FwFUYgBb6+dctcH1902FGJNYONk0HFFOY3W+GgGjtcPYzTn3CqNrXzsIwIBRVN/ijAmGG
	 C/UxRDtTuYrQh2GnY7N6bRHXLSm5F/L47IUtxwm/YFj4QvqOjfHBUGkxNK9Kl89fo4Lv7
	 4bIFHUETjKfOaIaZCc323P+/17Hx9GvvvQ++mc8gYFjCJHQTuPxGPACrgdKbFGx4BHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
	b=xEFAYnvNhaKVo09AZKkOV3Rd3wPED5/FutQpHeOQMCrGLXsVH9xTfDBuQ0YCE4aBd1tx
	 S6KfnIfVXJEkKAStrT8iSBam1oW6PZ05Tq07iJhRZFfSzPzzs7/2szdVElUiVwBDC9c4T
	 898LB/kHH37BpvU4xyYkeemR0zvz4BGtFCuZzRHrAo3RwQHwJkoALAfH/gaaSg3tFxLal
	 FB/TB/FajTuFhu0+sL4Vd9dEqsqCNf8+VLZVPMcxNOIxG67AVE7iqCplAjRYmlmblpU+m
	 9iaNEhfOhr0FAF7kDoRsglQs5zCP7+uDWW9sizeD/cQ68iHEjts8QULe8EFXzpIu+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+uXzqOL;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E06606A329
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 12:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+uXzqOL
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f048476ab9so66180725ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795955105; x=1796559905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
        b=P+uXzqOLj7uPFyBBqK/cGMLnxMpZEyJKfluXuTMHKZd7uSDCSpjzF8RpmCAk9NOKiC
         Xw962rbYG2P2PjVIHL87yW4KdQS5FE2nPhZrvtJCDiAh2foCP9dDJ/qB8T8wEW4fSq2D
         h+4PbazNC9DMkRrqZNL3L/zrKEuO2xOLzBwbydxxMFsHa2tfg2wPntVL/BtabGXLPTVB
         QkX/HdRjgHcUSkMfmo7M4Tg9NcNGRvrwmbaaxKbil9zD363ErVnIL9Ki8+T2HqDXQFtD
         mqf5c/om+p21SZe5j1lk4YG7KFmIKRA7svqA3LWJgJS1sJWzIAmWU5VCqfFJFedPQwLm
         3oBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955105; x=1796559905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
        b=vndro/KNGzl92pzK8quE+tZp9e8KYlIgvPvVoTabR7bvhYtvFNP11+xXAmzE77bD7i
         iqRDXodaCtkoi7BJShalP/93FcJVaor+5E0Z4A8+4Sg2B4EbSgphD+/yLHJwOlLIs7JT
         T5ZG7kcU4sIY+hEEAUL4/eTEQufX8UvMd28asrJrvtu3Ualr+DmEznZ/CEEMisPXSNMQ
         5yhi9S4ty9+kmZQiCRPZIPobHHkwTyo9qnjybzMpi8v/syOnz7+C+RuC+/6CSPHYLhJ9
         1U22Lr2ojOSIFFdpeSW8GCG/Qa1HOeKTtTDfU6npSERT3bFa3xVYNvybMFEFtFT2B4Wh
         IRwg==
X-Forwarded-Encrypted: i=1; AL+hErHEuOIHOoy4jmHJuU13DKZDB/s6RjxwLSePthfUgWq2vPC7L6+gTIdRlxeJunhOcXUB2sdnPu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z810Q/Ion5bghQZCNZo2mUrc6uTIdW56Y+5WniQW4XlBgPRLyno
	c5N2Zo/U4x4Au9H9Z+fAvvJ9tir8sTus2MrVocxdkb8Weno/1fnik4Iq
X-Gm-Gg: AZFdTZf7ACnhD6jdFI2V141xgoLZtf+SECLt77L/Pa1Nj9qgHxCqaEtkjp5TeqgL+H9
	6Ia2xsgZoi1bk9jNqihUvby/M/6H00uYnvPqa8XuwSNNOHsrv92Rg+WK5uJWD2JxPeyeYq/yxFA
	YQQKQz+Ymww1fzrGHms5gbW/f17iXE8vTJ8elEpzJEK23bBd6yYkO9Qk5NtPoYgQNaNgw4OTGfw
	SmTAUIC2DQzJd/HicVZIiVJ/j7SQwyn3idEdU4de6zitoEPTHmaELBL7r2cXB3FPGatErGOTpnV
	sB1pRW0pcM52wYUiJ3hr80O91BbSc5DtIlAzo9Ga3Ja2g+4W9VZpkfb8Y3d01PErIAZ6v4F1u69
	XQMAL2AS204mOLkejN7wak19BF7EuEn06irHfWZ2YD07pIAIXjIgmsQ8KlXlgk5titNAIxgTTUg
	A1pwn7kIB23yQOXpGZaflIkP4lW4XnQ3FNrccT6pmPkhPL4MS6U60Jm8Jbwjcc7rEuJOnkqNWLu
	AXIGGwPOeQacdBv47xXI+1qzIGU1TC+2sw2gM9lYOJ74SPkupKkAjpnOFjjWNAh0+H+nAN3PcAB
	dkvOebH6qfm1uvxYqxK2eQMrQhcGKHSUIMHHFGvZQYwGSO0A0pDRD0uY8dHD0dr9Lri9ks+JzJb
	q+5qiWGLo7/SlUfsuwjqUAG86zyPaJngzhXZ2R05ZUmlT6w==
X-Received: by 2002:a17:902:c408:b0:2f0:4df4:8985 with SMTP id d9443c01a7336-2f04df48cadmr291463215ad.42.1795955105223;
        Sun, 29 Nov 2026 04:25:05 -0800 (PST)
Received: from bud02 ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm11203865ad.28.2026.11.29.04.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:25:04 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: SeungJong Ha <engineer.jjhama@gmail.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] e100: fix use-after-free of the CB list in e100_clean_cbs()
Date: Sun, 29 Nov 2026 21:24:32 +0900
Message-ID: <20261129122433.3751894-1-engineer.jjhama@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com>
References: <20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com>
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

netdev AI review [1]:

> Can e100_tx_clean() reopen this gate while the list is being torn
> down?

Yes, through netpoll in the tx timeout, ringparam and self-test paths.
v2 frees the whole list under cb_lock, with dev_kfree_skb_any().

> A netpoll e100_tx_clean() that runs after cb_to_clean has been set to
> NULL would dereference NULL at cb->status.

Reproduced with netconsole and "ethtool -G", also without this patch.
I'll fix it on v2.

> the note about the prototype static analysis tool (and the Claude
> Code involvement) only appears below the --- line.

Moved into the changelog in v2.

The other points (the skb left in a CB after a TX DMA mapping error,
the device still running when the list is freed, the e100_up() error
path) are pre-existing and not touched by this series.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128-e100-cbs-uaf-v1-1-efda575f56e5%40gmail.com

pw-bot: cr
