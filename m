Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742729;
	b=sklYU/a2IiU+uiXclSwJhnarFf1dv0830SemAUXhPLpiuSKf9L1GeD42gIoHDTWbfIxJ
	 JiaSsOd3TThrSQBIHkVWhSVUjoQGw+LEuhKr+94HfaKQPv9tYvKa8XzppqXxO+KKL9dQ8
	 iFXU7RRvP8tdFk8iQv+04m6ba5My/U8/crVek/wy7044L9t7hqaG/AABvdDLDq9Fk+cgp
	 V6L5u6Lq/zYlYhYZIlc7Uyq8GnIOwULBHoSED57Kt1WQV2GL7q8lTwlUFH6/1FUsq9vAZ
	 xzI2LIFVCO2nwLLTLtcKy7SJQ3ojDvHL/ep3KA2QtxizmrdbWAJtaQGzf/27+z84C/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
	b=XPZVirJZ141UOJSfjXuVFNbXit0RU+yZI7pDVv5eXIGTUjR7i4ThRJt6AYGWW8cikwlw
	 h8NTa+NjygNG6QHFDu9HfQ08zYVySvY24+KV6NUwOq8AdRZxY21T3nDj6ZVTl0UJrMv8h
	 Bg2SDaO/ZtkAy68t6IJ/qve/ERiPTkLMJUY7k26aC22upexUdWBmJ9kcS99CAdsSunIHT
	 +s0nDYYrQanTKLMlDB6e3dg6w8ZTmT69qAO6Q6NBTbhQ+aqo3VG1T5UnmWoEKzh4LZW4z
	 9tdMaLo7M8XygZmXju30PuMZfcm6dcqBMYdwXNHqNhVS0p8dFXq+bCRkXg7ovIA4lLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF7D606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF7D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so54641975e9.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742727; x=1799347527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=lU8PHjliquXAfrDtPT+3fq1pnuhG1rWkiZKCryNwNPFXLKflInNixCg7E27uREn9VQ
         DLNd4a0i5dZb/1189PY/PTVef0xPmVSrRM9rljhOZGFWx+XahghuUMDuCF0DdQW7SnKu
         yO3DT3TBWyhTjplepkiaFJz8A/eBIfvSDDS3W/ksCyU7iuKzrrSGzVNsgmZ1G7TcJ83u
         1o4T0MCQaCNxgpkQCgpN6TRduN01wboRo7gwEm+D+oGlltSEb2IPs0fMAMOmFVf6QjHx
         Y1bS962mqMDI9bUuU36lKYDZDXtPSBTnmYcv/XvuU84gIFgQFOAPb4kouffbqlDTUMe0
         gjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742727; x=1799347527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=YqR9FDAwSC+wwdfH+6rEfLU8azymAeBhx1og8+ZPJ4178Qlry2efXXzgTnigJh8nFZ
         fe+D5JoTEtzSlf5R2SfitvM0p+5wFaVkNghf3KpMy+BvNIS7VWt7xG2EfnA6QmQEaRUh
         EuGQQ+GinNPq+AKV3O51oFMfYHfRv1XOPpXQ0AhCjjaDMQ0d5HQSVtwAGp1dkKhg3ZT3
         7C5H8mgwLuryzIIdscG2EkvXUjGEw5d2AWaWkfvNXN7FFeDbdLko1Y15k90Nn7U4WSnW
         348Y/NFnEPXHAfr5ppYaaN61ST4r65w+i9OjEtlPh+srlGnEaClaMah9r+mz44sPDCXb
         nKbA==
X-Forwarded-Encrypted: i=1; AL+hErHi2BNEj3gd72Ra3LTU5BO1Z1SJnu7YbE9Y/0FQVbEhlJWGOfnolRsLPoTO/6E3am4NBXPVOQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxhs9FYum5I75leoMtXB0ZFaHoZYjr0KJFnvkbSQQWR9WbX4qo
	eNMdqWiAzUJ/Fhex1xXIDEwyI+dubKc4ngcmb7H2Spt1UwoGluk24Mg=
X-Gm-Gg: AZFdTZe3J6uveJNBOecxfU6/2FlhULfz0L1MG97MeAhlxHF7X0sy4FvtKlZZm1hLnDW
	pJ9dHEDLVqx3C9RmMH6tiWopqajLUF4DVeVUNRkU7tQVXuEy9aP1TbFTRnpgIaE6PsAOhP9Ic36
	9dVbbBBfe+hYVuK0qylKcA3wxnnFFPvu9s1RLl2tkm0JPwhYES2AzWiQ3BECszS+fGf8QLeE0Fh
	ucDrZyglLPbhZqGewRcfYgju2bwfQhV0nTjzdV1CdDImfCX3EgMc1NcghKxeSHWXShE6EfliL4l
	gy2YLT14meuWXtemn+eXhwe7OJxaQtKLqorpEmA6t6QEhHbXDY/i5LqT6HZyXK7Mgf6Tgby3rzu
	eLgPj6DPMgTdqFhqUiFpgbHaKMPW9PCMQ41RyUcBwkUXv8Xe47PBU70zFah8Ph9uPCK+zhHCpMm
	zKaQoHFfX8oUjIEacY02dsVtuEYVoFjO4hdu9Viex9dBriYwRIpkJwPwb1LjZhpZboQEHPETDBh
	nScoTkaRudaUb/I9JZCDhHh7UKq0Wpz/Psjtn7fmc0rjI1eWQoYJ4wC7e/meLk8uX4krI+D7otL
	AQyaEhAV+JcUvu3in9Y2i6G0FIulr73lfanG
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr474580395e9.3.1798742726997;
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm608721515e9.4.2026.12.31.10.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent shift overflow
Date: Thu, 31 Dec 2026 18:45:18 +0000
Message-ID: <20261231184518.4045250-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rndis_filter_init_device() computes nvdev->pkt_align as
1 << init_complete->pkt_alignment_factor, where the factor
comes from the RNDIS INITIALIZE_COMPLETE message. When the
factor exceeds 31, the shift produces undefined behavior.
Values above PAGE_SIZE alignment are nonsensical for packet
padding.

Clamp the factor to ilog2(PAGE_SIZE) so that the shift
result stays within a valid and useful range.

Fixes: 7c3877f275ee ("hv_netvsc: Implement batching in send buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..7ecb721ce694d 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1118,7 +1118,9 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 	if (status == RNDIS_STATUS_SUCCESS) {
 		dev->state = RNDIS_DEV_INITIALIZED;
 		nvdev->max_pkt = init_complete->max_pkt_per_msg;
-		nvdev->pkt_align = 1 << init_complete->pkt_alignment_factor;
+		nvdev->pkt_align = 1 << min_t(u32,
+					      init_complete->pkt_alignment_factor,
+					      ilog2(PAGE_SIZE));
 		ret = 0;
 	} else {
 		dev->state = RNDIS_DEV_UNINITIALIZED;
-- 
2.47.3

