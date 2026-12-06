Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566972;
	b=Dbvu/5kafxMY+JqZm9UGeqLLQKV6S/D676GqVhtzoZKfxWHKm72q8SGURUXg0WBRQFmd
	 9LInA4ea6q+aIbgR6ZA7Gce3X/oY3HdRKwwR95Tm2tU+lTkOgxfm2NM+uZYnnHKpaB1je
	 /cb2tGsdRYbV+b6lHwe05KjaoHT1QkBidlz2yYn5ZFOM6ZmT4N9yM8lHB9tuyyvqFNVjX
	 ywUpBaAV+H6CJ40P/INqqDpKJOaXyCQhV0ERFjRAnt7v0fM76LXmZg6+p4UnbJq/c8YxJ
	 6QIUrIB2izaELK2+yEwYXqyAwA0z6Qi5UmaE859b0c4H8QSC3XSbfrxSmK/pWq9K/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
	b=1zlNvXca877RB076RuDKfcPP+NteJhNgD5XsnL4thFHNYm43eY96rib13Flc3z0CMSu+
	 Th3hJMvG4Abm6e8YyayswVfdn6cpxK6wBGieLrEBFUKRWKySX+DsJcpIuzWLeL6b6lAKv
	 GNMEv6pjLFVdUZGDvqq/EjsMxp+TddPcQu2kP8pivb7KaO8wYjvD0vm1f+tZ1+/xT4vZw
	 lTW/N4+dCs/ZWlZ97IZ4dfvDHPAVrI3R2xv2mWxWtPdWAA3nICIAGHhf0WcXxKk1F2cxi
	 d5RznMnB0ACQLpo+XJJ07WDcUH2Pf66H8J2Iz2zBS7eb7bg7oehpL/KsrKepv2hPW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjlvNONs;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A46606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjlvNONs
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7c04671bso261553885a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566971; x=1797171771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
        b=tjlvNONsUFSQTS+bgG2fCmXN0IAn7oS1q0zDiWrkGKkxAlJX+8C7wrRsHk3gLIWTjW
         /BsN6VNSFEY+x5o+HfcDfumMl/Epqlr/e99W7CLS7gQdIEe31ga9KMmPbpO2GQktkd3s
         SPKagIXNaddJ1JVHstjXOPBWYAOPpEURiGJiVqtZtnYoB73atkq7AoEUn2UiaEYkxaIp
         Giy4LR0mQPBZEKO69kLZUgrQonGFMNDJIpTXDRfPI7kaXEL47XHgRbBLNhCuNGQpyoT1
         Eqw2xS/n7WlNabbz/nhEJujDgaaFmdt2wVSLbLZa4EIlwBYM5FsLZFKFHUWL5LMK6Seg
         SwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566971; x=1797171771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
        b=0j1xLOz00t7kLVVS67FPeFU/fqan/FuPzk52Ak3R5Zb4uD76Kl4HXJaJP7GA5l4Tlp
         FMILH1dom515kwMJG9P357rtURhSQLd1vFWBTMHNeyu2XG2FsOpKZ2mfXzuc3sMPtKZA
         VZ1MWgAiHJOlaQFjzWnYi6Fq05CQo2dKZNDXLO86+nMYv6c+pLikY/glw0Oz32GbOJJS
         GNux0DX82vLLIZtYCzXqg7aEAQkw6XCzvl6nB0PhPRgNLAXCg5mFPurobXAVbBHfGAgj
         cMescXtyxD4GB01y+b8ExU0g6fltwKjLIrKwv5/04QSFjaThV2HXmNZMmWawETe9kJJp
         OaxQ==
X-Gm-Message-State: APuU4Z+55a74hTgPbP1OVwOuB44teUhlQ6TpvajoQcHMKe9s8WccgLlJ
	3qjLUMB4LsLrbUeBVk++H5boUvmmE3DLF48Xg2WbkizUp+loMRTMGuIg
X-Gm-Gg: AZFdTZdENu8e5IXjD/5Lu41MWgjj85pMeJGcgnuUw0Bs6BZcNvS6C0Vrg5X4taM9iEb
	kmcvpPe+ZUTJnS8IJJAWiWZhtvnJ0Q5TaaTw2KmlmcBwfNKhDCfrvS7lJShSEHqlzw0s04wlqC4
	Xx3ZijVEeJz87OlZ+XSWUwG2fu52TKd+geVyAvsrgUxmNTNCaWUozTaMwXtclptcW5SH/hAyMyr
	259pg8aycCireftzawg9TBPc53/h+ghdRwKFH7hRvkjLVAF7SLPUnHZDRX2FMkb89AQ3jZwQbkk
	peYXtNFWfma95VolVyXDr9+SXDDCY1IiWsId28GRBxNU8NkGE6x/n+gLqITTFtxUMbJlkehvY3k
	MSfMq+U9FauJTVDa6oRVk8Um6HKfMyKSzCSgxUf/s7mBqbDK6WNTvxFBMvYvuNJUZZSLAs9dXsc
	vlOsefgTOpPg7n6L9lAVan1Mhhjj2szY7FwwW5AZi/2OQ+9T3wrwhA9oskA0K5CZrCgkk+DzbJR
	L9NZtHJvDZffMsZhteF7elFGZKKEHi9DUY40hB58Vq2hESYubIDm87zDiujF/moGyi0l1lR6d82
	9OR5G0HxH1RZMkOvPgf1ndkRqa6m8VkQXBXj031avM+iPw4o3n/vlfxMb7Q=
X-Received: by 2002:a05:620a:2b8f:b0:93f:5a85:cf9 with SMTP id af79cd13be357-94a7228f91cmr1587614785a.7.1796566970821;
        Sun, 06 Dec 2026 06:22:50 -0800 (PST)
Received: from houminxi ([61.170.224.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm697838485a.31.2026.12.06.06.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:22:50 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 4/4] selftests: openvswitch: suppress pylint complexity warnings
Date: Sun,  6 Dec 2026 09:22:34 -0500
Message-ID: <20261206141541.pylint-v3-reply-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <178906092420.219967.14313598876360832725@kernel.org>
References: <20260908171859.1967327-5-houminxi@gmail.com> <178906092420.219967.14313598876360832725@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

The v4 draft addresses the file-wide suppression issue.

The commit message now describes the actual categories being disabled:
complexity checks, naming checks, unused-argument handling, and broad
exception handling. It no longer describes the error-category checks as
complexity or structural warnings.

The v4 draft also removes the module-wide disables for no-member and
not-callable. Those diagnostics are now suppressed only at the
indirect/runtime-generated call sites that pylint cannot resolve.

The module-wide disables for non-parent-init-called and
super-init-not-called are removed as well. The remaining suppressions are
limited to the classes whose initialization paths intentionally go
through the shared helper.

The redundant inline invalid-name suppression on dec_ttl is removed,
since invalid-name is already handled at the selected scope.

I left the inheritance of ovs_key_ct_tuple_ipv6 unchanged in this
warning-cleanup series. Changing that class hierarchy is a separate
structural change and needs its own behavior review rather than being
bundled into the pylint cleanup.

pw-bot: cr
