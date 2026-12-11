Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961678;
	b=FtHI9v+Tg2fvBS8iBaSwlyuCKIuRZ2/KdgKDN8C6koxLs853hAWGDryjwi5H2Z34dGfr
	 LGTwqNKirFtfgfDz7WG/QPBmapaswAAn/F6KA2ybDO3WapXGuG194jFY907ZBtslaDeTn
	 uN2McKs1oi3FpofNGq/mArZ28891VKhUHg8OU6dH31RM2sLDYcZmnHR6s/4bgnQjxXUMX
	 VuAFaMG0OE+vZGnjmrWNVpP9iPY/dkqhU29ukzA7xIpXNnJtcppP+i7CENugsLrU4EtJp
	 Da02SN//KroZfL1cYCSa4UG0Y60xJZcO8iw/arZxM1S+k0Lxa4ScYWII2PNFP55UPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
	b=26bG4gm8uj8WccIU0qTCfp/gfgtc8hMT4a+BesuyhTwkBRHjoeou/ULafi7I9I8jsykY
	 YfapsGUJKJXNvwfSv3SseZPyJMa49L4sJnHSJBSOaFj9FB4YINEIkT6zccwGrDrPN5Rwr
	 OAXMKosF19PcXd3TUI9U2Zx7oVLlrGwmIp5GWJDMSo80q6oMb9UVqxfRoOSqXM81TG1cp
	 rFupybboXW1Mn2abLqW+1khWaL9RvFAIInSym2htEZjf8rN4UE5EqXbLKZorIqsSrXF5N
	 aepbET0wsMjJ0CtuUUGz/Pt7FTHq9asL+KwiLdOKho6S47QCNpGzbRq2hT/FAti//4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNrr+2sf;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC98606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNrr+2sf
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so299856e87.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961676; x=1797566476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
        b=zNrr+2sfbHg3AKJAgzE0nfZRs1JZde5xDSnwwLGaNkhAcAEnJrsTgjlsY148wnSo1h
         rf/bQ+p4AGbI2rfOU2ccLPjzihhpj+sO6yrN3+TPEnZh+XgDoGSVQT1gsrQuDLJB8v4M
         u61kNRYAt+UQpR22uxUkgQEZEf0uHovXtYxiYF2/bcz8tgSXbqhRjv9Anhavei32yu1E
         VlR8E4s+ggO4hwgqCQ60xyEhxDJG1oZ1MmAKKXB0g3lNZ8zm3FoL17CPulONkaXZ+br6
         BKnYXFaG6I/rzKk8slTAQItodHHpKduWiYaaulOEkCuMO3LGGH32ZkfI819W75C3BbRu
         Nb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961676; x=1797566476;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
        b=WfNKEkihNdhtb9F+DfB+R31UZeq7XPj4SUDrkytuAZBAckztqciSYwvQNGEEXhdpdC
         Nu+1P0hmrA1WIU1xb9FeDNqhxQTuM5tozoOwsQsjhW+4pcsyp5m5m18A8aGIeBX0QdCK
         zfO5D8LIwLyxULAihq6tG/38Q4q3vIyldzFg1Rsxa9/qiqdlnErATCTAEoTJAoTcuDBY
         Cs0VcnFp0ll7SjtJObfUrHBDIW8+uXIoo50k9zl9VoyHEc47vVDAf11mA8hSFNiy/3Cp
         CA1HVG9w6BbI3ajynMLQy3h2OVv9Me6HDVfr+Z9wyOkNfL/7iyX5eJWiUjSx7LdJjkye
         fpCw==
X-Gm-Message-State: AB4q+uHKf9ZlGmIp+ADCfs+ZDgGYnhO3HKeZk92oTVvzlN8WjXVVUHkE
	vVv91q5dsqkuE0yt6GDOQfkFpUQFpev/VhAWbICerf2z95cH/A6+VniL
X-Gm-Gg: AZFdTZcQNMEsokI0yaK1dTno2R/2fRwb4+QhBMxLn2c2rZV31mJcZ/Vy0KV9eqJ4psJ
	Sjw015XbfiFvqXntbFjDLz+mtxcdEF+uYnAN83FTog+iG6k1o4ilDKiIRxqv/d4UQslVebxGg0b
	mcnFt/L1HzCuTyPFa3aRiX1DOC4Lr4GWCSLPse/uYINA6UmxoxcHtjOQjGifoWyqHL/Z7wpUQqT
	CSH83GRiju0gKSEfTAaCPWAxWzoCatIVfPJ96dXDUUX8usjHq4pkXgi1Fjlv96rB3hdyCSOvbWH
	kjaDQU5cYtWIBbUW396bf2ezCBpTFwJYVqWk3XC6oq/7Mw49GX4rh8Kjyrl/Qvd8Mde8Y82uGnu
	n1q2I2Yg4FSg9U9SL7zHtctUDbvGv4T84VxrA4mjOaSuIhhPKRGec1I9yrqM7R6nDjrVqfChVaY
	uuhbDB4QSU6qlGm1KkYToxZnBab2k+gpkMtHsr7YULf91zqcNEJ7BgsDd9xZhBUAaVk8JV1VH29
	jqUv5Fvct/wOHOyPpxMONWv2/rd+hTUoUZzuhv8e2IiTQ5YqQc7xK/wLHFAbXoLWLEd/LJ4E56M
	r4yMBDXdoEE0R8HgV5ug/y0+lSTMDMKVlmeRVDJDiJp7LZPcHLGwAU0KnNgB6Fdq7GEjpAE1zQ=
	=
X-Received: by 2002:a05:6512:3da9:b0:5c3:a4ef:df25 with SMTP id 2adb3069b0e04-5c5055012e0mr271311e87.32.1796961676260;
        Thu, 10 Dec 2026 20:01:16 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a38400sm265921e87.47.2026.12.10.20.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:01:15 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Fri, 11 Dec 2026 07:01:12 +0300
Message-ID: <20261211040113.667418-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179688482825.3148.4206522565918019949@kernel.org>
References: <20261208033824.215908-6-littlesmilingcloud@gmail.com> <179688482825.3148.4206522565918019949@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

Thanks for the review. I've reworked patch 5/5 for the next revision,
using Matthias's attached version as the starting point. It keeps
the existing matrix and table layout, extends them to keyed GRE
and ERSPAN v1/v2, and adds a separate COS result column.

> Does this change the exit code when the environment lacks a needed
> driver?

Yes, the early ERR=1 in v9 changed that behavior. The reworked patch
keeps ERR=4 during setup and preserves the original interrupt
handling. It also preserves the original exit 0 when all cases
are skipped. I checked the setup-failure, interrupt-handler and
empty-run exit codes with fault injection in a VM.

> Could the version-specific test results go below
> the --- line or into the cover letter?

Moved the revision-specific results below the --- line. The commit
message now names the COS and inner-protocol fixes exercised by
the new checks.

> Can a tcpdump read failure here abort the whole script?

The capture and pcap reads now have explicit error handling. A failed
capture or read produces failed checks for that row and the matrix
continues. The capture also has a timeout. I checked the error paths
with fault injection.

> Could the cos variant also check the fixed outer fields, or could the
> header comment be narrowed?

Every ERSPAN case now checks both the outer TOS/TTL and COS from the
same captured packet. For fixed outer fields and an IP payload, the
inner DS field is 0xb8 and the configured outer TOS has its top three
bits different from 5. The capture filter is independent of these
expected values. I checked that incorrect COS fails with correct
outer fields, and incorrect fixed outer TOS fails with correct COS.

The expanded matrix covers both outer families, fixed and inherited
fields, IPv4, IPv6 and ARP payloads, and tagged and untagged frames.
ARP expects COS zero. For ip6erspan, encaplimit is disabled so that
the capture offsets are the same for IP and ARP payloads.

I ran the reworked test in QEMU on net-next d61ae230f2f0 and on the
same base with the v9 kernel changes. Each run covered 144 cases,
with 144 outer-field checks and 48 additional ERSPAN COS checks.

                           Base       With v9
  Original cases           72/72      72/72
  Outer-field checks      124/144    134/144
  ERSPAN COS checks        32/48      48/48

The ten remaining outer-field failures also occur on the base.
Two are keyed IPv4 GRE with VLAN and inheritance, four are IPv4
ERSPAN with VLAN and inheritance, and four are ip6erspan ARP with
fixed traffic class. The test retains the configured values as
its expectations, so both runs return failure for these existing
bugs. The ARP traffic-class issue is on our follow-up list.

Thanks,
Anton

pw-bot: cr
