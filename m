Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837725;
	b=AhcpWq2X4KZ1pGtABtsDMyePXBfDxBYwQEMiCxZ+jF3IWHSYgNj06O0JFczSXKiLi619
	 c4Zx5eCDzVenJh8ReNkwYbeZbSoyMzMo4i53oeoW6z+iasu8ZeWm+DyCjNDTpfPTDTzpM
	 Z7vWq4NA3m6IlY32UNUka+MemUZkpt31F17Ovj7G29v+hY9BrqHQ931+ffHYbY1Mp0bzB
	 aWZVEWpXaslVwc1qFbGgh5fjz4DZAljz3bc4X2XznTugvLj6okdZVVi2DDsQePrOBYJR0
	 8RsxeavETiHlLVodsyMsFCEZTz38BQcK2U47X+L1oYXk9qHcTFZs2rWZnkK3daacgpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837725;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1bUfI2sawS2ucMZNpq2GaVTdkRM5UlNq1xPSgNej7cs=;
	b=PMXsqLQtc74+UxKVVDkgzjMzxiTLmJOy+FHfQXRailK5mlVPQQCln+VM6U+boyyiYIQC
	 oc0NCpqIzFHCNYgxYLvFZaRKTp/ZLsSobvmJPDwE61nNLerH1umRSHWfhntAtsUYZIiaK
	 PaPO33tj1MTxemd8fcJUfTNiXZvbTnqq6ULkI8LEY5CDkVl3WfmB5mQfYtk7100XpOZGJ
	 Fxg5JEyJUQfVLItU+s8XUhfhLugJP5HGxjIxDF1qYp0Cjr6WkYG3OE4dZiLrSoEMnwE4/
	 dEpDVbaYmhcCQmojT4cyMD//dge13SH7vbIWTxAH/hQWe4VKMLMprBLztFq6BnOALvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EAC606A33B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EAC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S9;
	Mon, 21 Dec 2026 15:21:57 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev@vger.kernel.org
Cc: David S. Miller <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>
Subject: [BUG] net: enc28j60: spi_transfer_buf lacks ARCH_DMA_MINALIGN
 cacheline isolation
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769963.7822.3232674653295977225@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S9
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF4fCrW8AF1UuF13Cr4kJFb_yoW8Wr47pa
	y3Kayqv3y8t34kCas7Cr4jvryYg3Zagry3K3ykJwsYqa4qyryfZ3WqkFs8ZF1DGr1SkF17
	Zr42g3s7ua1DAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAV
	WUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUgXTQUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Move `spi_transfer_buf` onto an `ARCH_DMA_MINALIGN`-aligned boundary (and separate concurrent `tx_buf` and `rx_buf` into distinct cacheline-aligned buffers) in `struct enc28j60_net` (`drivers/net/ethernet/microchip/enc28j60.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/microchip/enc28j60.c:71`

```c
	u16 max_pk_counter;	/* statistics: max packet counter */
	u16 tx_retry_count;
	bool hw_enable;
	bool full_duplex;
	int rxfilter;
	u32 msg_enable;
	u8 spi_transfer_buf[SPI_TRANSFER_BUF_LEN];
};

/* use ethtool to change the level for any given device */
static struct {
	u32 msg_enable;
} debug = { -1 };
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/net/ethernet/microchip/enc28j60.c:71` (`struct enc28j60_net`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

