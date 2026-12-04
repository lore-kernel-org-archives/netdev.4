Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411153;
	b=MLpTkWWgEnpnj0bqYRLeBNWreL6JZx/tI6t6gZ2NS6ZAPrtCPPApk3hLdec9iPekmUv6
	 5MdXXKopIaa5CJe5Fk7oba5DzypnZONymI+uC873G+9V+MIpoZJJL5D/RV6oePwu7OplI
	 PlQhNmm8JNkN5dGGYwG4W4PLfxygar+kfx9WfC2MRKDwBbut2btSi72bz5WTJalgTN+P/
	 BtEA3zQW6KRIBdnE0scBogeZzC+bFnkVRZMzIFrtc+rc8uy5Ltxr0sKcafEnoG80J6Oxq
	 xPX8xS0iW02gUE3AtBzMxmoL3qzgKPhD7ZIWI3qNl2TcbElpoHPktDU6Anpwj7BTi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
	b=rA907QmL5XeJfObgnDJ7C+Sr4o5BXVq6jQjECYNT78tXXT7iwq1JOdoiwu/FXmVoHTSD
	 0Df8OD1kkXR37eRLwGwiZd4U7aESKK5ToleIdJ82gWLXn3f7Uz7i89SzIIqXh14mEHchx
	 DnLLmMqjDROd4dRzPFXRiRzS5VR/ly6Nuj9MC5qL+qcWMVV526iTJwJzeILOhAx11ibXO
	 8FLu2nhzwSEaKvHGUkMRt3rV/YtKtEEhuqrmoHs2eSNAMtq+JL1ErWzhZgkYFXEcS3ZHD
	 RKdFB4NbOcwVqBtSmIPxsBYyBc1UdcHoCxG49K3c0/6gu8D1twGDG2ULGdIcIp5Tcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwh8BFoJ;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9833606A683
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9833606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwh8BFoJ
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1172230c88.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411151; x=1797015951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
        b=cwh8BFoJtywl8102gn15cZDHKKIQHBAS3tT5dblyG5tmJIa6w7HAn/SDpsZC15jHl/
         2C6yVaHqOGyFgvpqBYh1JOIxYsprETF1u0QNtzGRV01SulADkIg3H2CTg3HKhKWJPIGi
         00XD6iUq6S5hEWTgSL5KN9A2+Oq3fAqY4QEzavLhzJDjEQrX+8HTexR4qogIm4R5o9My
         GCk2+PmeOz/t0JEGtSHP1GlQOU/KYXh9eSVxFnDrfYKMiICSUxcT7kgstCXMmZo5xfL7
         eynY/asMC76NoiFEzPLhDHlhycB8+E0LiqWQt0MeeYMcivs2TSI+K5OuuESz09v4kUPp
         wyAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411151; x=1797015951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
        b=ltDCbCBLqvoHVoLAvDsPE2FRBXMV9aMZMnhzR11uarczHYkXuslqeF9P+QCSevBXPy
         DuLqb4jIquRtHhQF16x665/993kYbjfXBchkhsEB/SOgt/SUPWacfbpSII9yvdtOa28H
         /QOri/hMA+JTQoXu32AQ+3TxVG38dKLYUcLMEJ3aKxlUU/n1n9bS1TOYL2Ib1rJYiSqU
         V+p3V/mp8tXaql+IRuaDzaswWSXbbXN5WCmy/W0VTXTqv2jIBwktIKiVeEUP9r+0HA8G
         LvlKFFWgB0mSubdpfrTzAm7IxNGEahZaZBF5N2DoqliJxm2BKt/Rn4MiZUKApwth9Bis
         6/5A==
X-Gm-Message-State: AB4q+uHSkvQ42scBT9pZXK8dKtDGQAX8pzirw6v9rYdWMNFMqrjAmoxi
	aCBDFHrJGjJ4GQ5Zqy1YR0Tja0NYUKagnAHk+z5lK1n7jrOJOEMmnU02RT/bv1WW
X-Gm-Gg: AZFdTZfq7oE0xvTnuhPFfMLlOCrzYYNr4RZTxElew9bgfxKi7v6RquI/BtYagwyrEZQ
	5Xi13dAMHn5NX1orAyKshM5UHnxKMKZnbaxm1/ivTC144CNxAxPjR7CTpJpg4GjYtgu9gL/Lpu8
	Vf5HQyVW1egiU3NrTQPYPJd2ErFrjr4W10Bp89XUQSxW2uVr9PuK4K6DU78rfZQHxc1DdOWxFue
	jRlftEusDhQayGWYcb7hoBYnNe4lvOHRC9U+qSIy1x2b1N1+rPHoV6H4GQukZaK997v8Vveiv9Z
	Zwr742S190p/RbSIH7HWiEstibUVmBcLNAfPNhKcQsQkmJjbX4+ixpXStoFYjiS0hdVPPqDtFem
	nlT/O45unHM/btW4opz8p0igWRYkt0r56mr8px4B8Y6IrDNBe/h86ORi+OFYZ7aVD1dlVopL5Ra
	eKe0vN1sqACWahtiG09Gy8OKJSIMwiQw9S34mBZKMvu9d1altAt4SuixYLrHag65bat/pBwQ1Qv
	7kr0KGv3LFtRIJpTGfpaKgttTLWe/DPpkSQsN3I+DIY9NXL9Iamn11BabLnffDwDAbOm0Vs/jZ/
	xL9jEBU8Eg+BSrGnxY83XQ13f3dnjjNPNuyxLPlbVAGvDgY79z0/JJvBEJqYzO6pzjWcy8yCUgd
	sfUoyIrs1qo7+S4NvDq8EMCIPwmd9
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr2831310eec.14.1796411150839;
        Fri, 04 Dec 2026 11:05:50 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10400518eec.5.2026.12.04.11.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:05:50 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v10 0/2] tc: fq_pie: add per-flow class statistics support
Date: Sat,  5 Dec 2026 00:35:36 +0530
Message-Id: <20261204190538.642275-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE exposes no per-flow AQM state in userspace today. This series
adds tc support for printing per-flow statistics via
'tc -s class show', matching the kernel fq_pie class ops series.

The corresponding kernel series can be viewed here:
https://lore.kernel.org/netdev/20261204190143.633361-1-hemendranaik@gmail.com/

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats/
---
Changelog:

v10:
- No code changes since v9.
- Rebased and reposted patch since corresponding kernel series was reposted.

v9: https://lore.kernel.org/netdev/20261109071748.438946-1-hemendranaik@gmail.com/
- No code changes since v8.
- Rebased and reposted patch since corresponding kernel series was reposted.

v8: https://lore.kernel.org/netdev/20260928044020.8304-1-hemendranaik@gmail.com/
- No code changes since v7.
- Rebased and reposted patch since corresponding kernel series was reposted.

v7: https://lore.kernel.org/all/20260922211139.38570-1-hemendranaik@gmail.com/
- Removed UAPI header changes. The series now contains 2 commits.

v6: https://lore.kernel.org/netdev/20260919061254.39678-1-hemendranaik@gmail.com/
- No code changes since v5.
- Rebased over the latest iproute2-next tree and re-submitted patch.

v5: https://lore.kernel.org/netdev/20260902040221.83734-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments (folded into patch 1/3):
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is now a direct
   struct member in the UAPI header.

v4: https://lore.kernel.org/netdev/20260727165028.106817-1-hemendranaik@gmail.com/
- Split into 3 patches: fq_pie class stats, pie avg_dq_rate
  formatting, and tc_pie_xstats comment fixes.

v3: https://lore.kernel.org/netdev/20260630184453.171410-1-hemendranaik@gmail.com/
- Moved print_nl() into each xstats type block to preserve output
  formatting.

v2: https://lore.kernel.org/netdev/20260614130729.10076-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue.

v1: https://lore.kernel.org/netdev/20260531131411.28213-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (2):
  tc: fq_pie: add support for printing per-flow PIE statistics
  tc: pie: print avg_dq_rate in human-readable format

 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 man/man8/tc-pie.8    |  2 +-
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 tc/q_pie.c           |  4 +--
 4 files changed, 61 insertions(+), 22 deletions(-)

-- 
2.34.1

