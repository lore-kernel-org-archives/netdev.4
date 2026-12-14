Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283322;
	b=yF/Pd0538GREZwJL6I2X3+9Q3tVqc76eTc8JC2G8+eQ8hryAQNKULpsdZy3C86/Eets4
	 KP8LQR42KDCMo7MzH483MUvfEzhsXJefFB+JOUVNcFAD23u/qHE8L2XuwKnns5n6xyN9v
	 +nvOgIli7C8AXEY6kc2oDJzc1ffrtVh/6C6EalmJIwxrF/1u+5f1U0t0xNIQySr/lRkmT
	 S0e2CC3hQupZwbh8f9X/zH2lsbsxaLYrSp3cGRf5aJ6jatGY0AEeXhGXXMuBdSu5CejfO
	 +KFrTu1svafM7AfWRkTFZMMv7GrL+4wUdcK48YmrGr0t7YECdisZd76sDeHqO74Rxow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
	b=c1xjiABl2sGfTiAM40GZOLHGf1u5E5bjCpPvu3KBqUqxjhPIuDxIshDAifFc1PZTvjCH
	 M/8JMdleDvyFWcRPJADDtrI6fPUg9YhxIa2SXoZI7LaUwplA8oWC6tv7eUF2ziNQiVbOi
	 coZvBhls2HJdjT+ZoY8ZIEBCsLXUOU655Cjy2hnym6nBkbAEiRYkj63r8Rjhr0L4D6bOa
	 a1DXL2jpz6TsXpeFiAlUExJEt89WFeR4P0E0tAlTR6RSwvhya0aVwav8GEiy2A5D8nWbt
	 RKcwMRjD4+ZiQ5xqCvJBUMsdtbrzrbexFDqBnCqW+4++BfFBw7rVaf5hg6Egh9ib5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="g/C4I0Ls";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B8D606A31F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=g/C4I0Ls
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso1281eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283321; x=1797888121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=g/C4I0LsXAt6NP8QYSkOogA+XIhFkb9nDCs8jxsAeJagFmaren7Fcdkq5fl9AicGqM
         rrtfvXSyPV6OIRbKQBOVCdK5e5foX1qgdazDDOq1K3QM5SY6j4V8mGDLO1n2Jc64K2Pa
         +XBbS3Z21SJdi/AOrU6K3ZO1n3mHf0nXl92Lu3M5X8qCf+LcvEoHrwbwRXmi8tLC9rlo
         mFlsVZTRfkdenvz+ZxcCUXhgoXVyxGqm7N39jPt2o9T4zMQqWpsEc89iaQHl5B5O+xD6
         QvBlW/0SXJLI0esoePEPlNnqiKcCHtmmY23M3NHeol+Uwcqf3GDMTSVlcT4O7mhoXakO
         3ivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283321; x=1797888121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=jrRoIkdeKxAK1pdTlrvYaynRz846/6uTp57xLwFACvnb1eQDJkA69mLBXEzGTBopv/
         ByuiebVKli8z33a9yk7rkJMjzrDNqNHCJTN42XtEFiblh0qWMWRv5ELSRv8ne+ZDqtsd
         ca/sg47wQE432Dr6nUg8zblkpTq3Ykv990OQ6VBkrQcUetMO0iG4NgONp94z1HQC3VTp
         6x0r2phOJErJZHTbbkIe9xkkPhkdtlbz839RX/xsvIZ1e7hi0wKANxy0i4CkhCIlakF9
         pxA+zKbC48Hcvt2ot2Nb5kDDzU9v0oSh/jQrdPyASyPKQP7GLXyudAh9tD9JC/UWYtIY
         zLbQ==
X-Forwarded-Encrypted: i=1; AL+hErELhZfaxEtlvNcON05dMJQfhz8zy1RwBs6IVU67UiNZpS8JyorvutDTCCap4hKrnvAi0tulh9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIoo/tGINAPh9sGDSVO3BIOfvn8yC6/1HCKntjARzFOlvePB0e
	3NHzbzD1V6eVXTMZVS8Xhbtlk3uUWnX3I1xx2un/DYwUq/UY6b1/E5012oCQ261nMtE=
X-Gm-Gg: AZFdTZcy8BkW25wy39VFpHoxfCAMM/q+NbkunJaS9RqzUjqqIgvuCATWcy//f3JKJXa
	FS8PFLcv4mkg1EtibDqbrjAuznQvZBbdcp1FOrmHY8yRlOjwZoCXPvTIQbbG6olefpW3QtFeHpJ
	jqK2QrZZMa9AouL+oHy48fyBVfJ/0SvcRbVfd6gb3jjqoP570WpjCrlp0Yym6/wP863b1eyRka1
	CD1eQ+h41efYjbTvlS3Zm7WKpCmlKy3JFVcDaKrKOa7QoBWBPc2+aa8pMkCYr2PN3EtWchLbmNN
	Tw1LZUcHoAE0wE7UE5HKekzlWVS9bG0LFMeNB6CesJgCDAA1Lc7Fedn20yMzmRh4lTyAHSUiwgi
	L0YMrHwUneqBiOEzsyUONPV8LJJr9Zzoz/9daIyDDK4QUwKf8hMoAcOlVC82+Yh+N21okE5wSLI
	z1Zjy5nUAnG3T5+owp9QUSrmU3zIGm60xbnTHQOuDK6RwDkwcSiziRPsQDqQwIUcXfFKB/XWDv5
	Oum/Iy0gUQzteysUKkEwLDjNO+wRhgtINOw8OabrAIjwPgdRKmiB+AMRDBQCtObXc367NlNycCU
	mqP7nAKpkiSDe918X5O1xlXfD97+6jah2uVLRoRERZTE0ucaGe0HPeZZ4h53fgkLwgq/57R0wkb
	bS7e3/j5PHXqmndFKl4ETpj3pKwU=
X-Received: by 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389f6411f3dmr10361393eec.21.1797283320978;
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30871756eec.17.2026.12.14.13.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com
Subject: Re: [PATCH net-next v6 05/12] amt: forward multicast data over IPv6
Date: Mon, 14 Dec 2026 21:21:57 +0000
Message-ID: <20261214212158.1960711-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627239875.3146.7780779712413401386@kernel.org>
References: <20261202043200.286260-6-omar@blockcast.net> <179627239875.3146.7780779712413401386@kernel.org>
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

On Thu, 03 Dec 2026 04:33:18 +0000, netdev-bot+sashiko@kernel.org wrote:

The DF=0 case is a real gap against s5.3.3.6.2.1: the relay should
fragment the IPv4 datagram first, and v6 did not. Over an IPv4 outer
transport such a datagram arrived in outer fragments; an IPv6 one has no
outer fragmentation, so it was dropped. The v6 message wrongly compared
the two.

v7 will fix it. An IPv4 payload above the tunnel MTU with DF clear will
be fragmented to the tunnel MTU before it is encapsulated, on each
tunnel's own copy (the MTU differs per tunnel), and every fragment is one
Multicast Data message. A packet with DF set, IP options or GSO is still
dropped. amt_v6.sh will test both DF cases.
