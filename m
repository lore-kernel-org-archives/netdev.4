Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927819;
	b=0Cn+VBcI+FSQ7dNbjG7a21XIqP2RWKTHEIG2wNDC/rhz0CerZLGeIW1SLHZ82tRdkncn
	 ZAmuxncKMRur3Zaegu+odMARU1AM2OCz5+ROcYTo+2sxH8wyVdIp8SRabepsp6TVQDxqk
	 8/+iOSaLdhbx/FI+sZtoRiEJgyRMi1ziS172pWc/GBox2RCAFuktWlHrILX5QoEImMtkR
	 DMxa0pwzb+HfDQXf1NddABDq+W4O37bp19ogRoXphuHCCLYIJz0dme8FgFNrP6Oc5mKkA
	 fxRWDaL8KtXO3H6WuK28LMgrcZ6zzFJY7s+nAx62BIpYizqOmtH7NpRawIUW5gaXlHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
	b=viohTm+NJvV+5Kuu6BjFNdtvKhaBOBOuuDXy+31ZYTGjVGSomCqxUz2m8vYlE/B//HkJ
	 dsZWWptFG6XlbTNMJo5RYr3piKMNUSpXKXRAIxPsDzikpr5rm4vg0MrCKCRz08/0TJv3w
	 o+lG0xwjkgey5PPJOM+6Dvv5uQ+GhmipWcVKYRr38kPEpo2EVQ3t7clUwY0G1jz+Mqit9
	 /SSgeIXw2JDBGUxqbU8c71qUQ0hs6+Bupz9svPLZ3sCrGtZG8FJ2teioQIB6Q497gNnYT
	 95S+VOHlHGYJTlUwkWjxi74FrRDn+qZFvod2U9l3RHDPeYNW7NJmpf//5b97KufugDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YJYRuZ3G;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABA8606A68E
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABA8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YJYRuZ3G
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b563e32936so4992414c88.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 20:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927818; x=1796532618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=YJYRuZ3G1CcLv8WhvnnAjs6e3t87+re8LIRnpPtsXIsjPW+493DsOpW2hxzIfaDHQ+
         gOfFimlDGXa5dl360BmFaGQ93RcVKkfOdWIeijY0s1HkGaUQql09qLZFBBfjZQCpZmuc
         p32M0oD8B9BIexDY8pjgRRyRNqor4Pg8xNePF9QAEfxV7eBv00n4fX4mr+R1PecT9wLV
         XGGyTM9t7jhcITRtfvk1xdrsAdYJJCt7PrKxGTzecCPPDHQ2p80DDQ3eg1qXMt5XR7C6
         7mU+U4HcH9jgYRLVK2iysrrPTR0gdOrIvD55yqXoQf8lGdAjQBtiWA4JfpvAJz/DcUdD
         5a4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927818; x=1796532618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=ter7kyrkn2PBVzl42wtZwPhIWeZNv39FvyBi64i9Kv9snxLmPDHG8+mGJesSQddNX2
         d0MO4rDyrst46OXE0Cfhx9G9GuF+vJjJ51AOkHUoNPFutmvbeTqSCz6QJ0p14IsJEGUj
         +nCKa8oUBwSVcy9Trk0V4ZA5T1GpDxgjxXktJcD2nmuHwR8aXiZ3puxSRn+RzEIBuow8
         wE32k923cdAUvlS/cgj62lWG3tEa4jvXfrKjxDdEAJhlN4vN15NAd3XYdMP7Qhp9cjQJ
         HpyaZvvqeTEUz9wbLOzNNGVrZVL1gaydcg0b1BdSJcYe97HGMxeLU8OaeGbDdOUBMK+W
         zJWw==
X-Forwarded-Encrypted: i=1; AL+hErHhQryhtdUdSBoQGRDWCoqsm8+aTCoBNTKwQYCHiIAeXfWE6i4Dbs10oJqio1sb0eNxr7m925Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K10sSRlsXj+oOWe5JigOsfMyzDuCVzZ4ZVUYAH/TaNMTjH0Du
	7RqfTYFdTh1HPGanMkpesiDxYByTiS3u1m54KEBQTkT/DRwdjDlbMvxf+eMJNy1kYmXTmKDsXQK
	ynABz+xENYNVFtBzhdy84lx01TebWqSjTmBDyY7udeHO2IXguRIGf
X-Gm-Gg: AZFdTZeA9rdycMYZT9aJgIfpoGJqqZZGJXnNdTYVqMxNKsigqeUrSfRggl+CO08urUu
	epi1M1yQ7fRZts8M6bRTaR+eEUgfSZzSBZVk9u5e2+AvWMuaUWG1X7tF3hPnLS9Ilf509niMdAN
	OiiLOHyD8umvVB/EbuX49TRss5HmjvHq0lJWhXFGoVJCzDAoc3j0Ps69X0UnnROeAU0pmlWhcI2
	Z7uT99eZeyuYyIyEXAatOr41NgeWloDky7LxfMc9BBJrS5+DGk0wi5V8cRoYLeMNlPrhPiNGJcS
	fBqADr6uVHLDFHKdR0h9+2ZH7Pwrhw4fkS0hLrZsPcEY/uwB1GNggyclYVQ4O0hIQTWP9HJNqp6
	2VHcCnxOEZp9Mrpud28mWaK/AsJg=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr27544088eec.10.1795927818168;
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 2/3] xfrm: iptfs: count the IP-TFS header in the ESP padding
Date: Sat, 28 Nov 2026 21:50:10 -0700
Message-ID: <b29b7bec-1cad-412d-a8ae-403ee82259f9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

__iptfs_get_inner_mtu() aligns the room left for data to the cipher
block size without the 4-byte IP-TFS header, which header_len counts but
which ESP pads together with the data. With AES-CBC suites, ESP then
pads full outer packets past the MTU by up to 12 bytes: 1512 bytes on a
1500-byte IPv4 path with HMAC-SHA1-96. Their outer header has DF set,
so they are dropped, and forwarded traffic that fills outer packets is
lost; a TCP connection through such an SA moves no data. AEADs such as
AES-GCM are not affected.

Count the IP-TFS header (x->props.enc_hdr_len) in the aligned region,
as ESP does.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master, without kernel
changes: of 200 datagrams of 1500 bytes that a gateway forwarded into
an AES-CBC, HMAC-SHA1-96 SA over 1500-byte links, none arrived.
Tested: with this patch all 200 arrive, and the largest outer packet
is 1496 bytes.
Not tested: hardware ESP offload, the existing net selftests.

 net/xfrm/xfrm_iptfs.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index c204f41a57f59..bd4d445428d6c 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2501,15 +2501,20 @@ static u32 __iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 
 	aead = x->data;
 	blksize = ALIGN(crypto_aead_blocksize(aead), 4);
-	overhead = x->props.header_len + crypto_aead_authsize(aead);
+	/* ESP pads the IP-TFS header (enc_hdr_len), the data and its own
+	 * 2-byte trailer together to blksize, so the IP-TFS header belongs
+	 * to the aligned payload, not to the overhead.
+	 */
+	overhead = x->props.header_len - x->props.enc_hdr_len +
+		   crypto_aead_authsize(aead);
 	if (outer_mtu <= overhead)
 		return 0;
 
 	payload = (outer_mtu - overhead) & ~(blksize - 1);
-	if (payload <= 2)
+	if (payload <= x->props.enc_hdr_len + 2)
 		return 0;
 
-	return payload - 2;
+	return payload - x->props.enc_hdr_len - 2;
 }
 
 /**
-- 
2.53.0

