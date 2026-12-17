Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=DfFx0rVi2uwOiQ17VCMIPPqflYiPSr8lB0O23PqjyP6NuunykYMmGYR6jFSrAvaB6ZWb
	 umFYNmiJ+9+jt9zPuGVPA34Tj2SjUz/EEwxr1jve/r4dH1/jw4gU8QUPXC07nmhpX7vD1
	 RV2QSbMmkrgeXe0WDhArf53mO7xaTV/4p4+5CTfcuOYMOcHZ6ju/NQAW1UDzTpK3G0ei0
	 WyUfrRFwcL2OXo9th4PWAUZ+mMU0AHHuKTS3+ZCOf4Tb30uiwnLb/eUHhVNDLgYqszbdB
	 LKNvf92SxxEBp7YIi48yQ8EtKCjLEMnr7/aJELo5oIt5vQZ7IZJx+ymDVsuTRDU78Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
	b=rluejOc2SxZwcxiqNtkKEtEfmRgYbNI/uMtHga+oBweIE1asdTNMfJAmzzkDrgjgWbZd
	 mqMO4ar7PMyhLDUCUyQTIyhCwP6lQ3ktV63su73ElHq5DJeTkTQ4WxCjiWU1icAsYVJVp
	 YH7xBwTNtKnmfax/LoC4w1ul2X/Y0Dxh5gzAva5eAg4vjiUZT1yzJpT1ceSjbPjwPYbUf
	 IljzpfoiQyWVhyOMR+l7JjJrNhCxg1PuoMxlethkrr44jZzfxBmlSTzl4eD0UZ12mZ4Ns
	 07RtDevCnuVLXvh28XBVECfsIjTetPYacTffCFlILsq3zMpfjI9/9+gbbvUXNSVLwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qC3VjMP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC91D60A3804
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC91D60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qC3VjMP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso335577f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527498; x=1798132298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=0qC3VjMPRZA1kvoJT2tl1OXwHBR67/BGDrBz042U+xeCZbHZTldBH1zA6XLnffHO7x
         55lTlA/4NMyjCuQf1xKb0yExsUb4mSl2DJFlsvMYJINffoiUDjdFoZufhGwoOTMxU8ak
         W/XkS/Wi8zqWwTtIctuZLzGJxq6gFJpOy4sNm83p4KsR+bgycxbcgqGGuBGzUozXeD8R
         u1R0QvuLXVFfG0iIj7SpyHB6vvdgZ5GegjheL/OpE/sRIaZ9AXfKxvHhSK59ei6/uFCU
         1OpBgIJ7ybuDrqdMyah8/pdtwAR7tHOKlPAkfrFWQE4p6p/jdRrKRdhz7b/0d1ADYtZQ
         0hYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527498; x=1798132298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=Meoeh7SqswGAg7ZPzA4jEgywJFtBd+iU4UkRReEJJ0CGfPgf4PuDOp8eav8Picd6B/
         kJu1FGERRAfFHYNdDNitmNLsidtzK4/jmbV37spDtki5oSWPM56+CsCU5xKbxV/by/r8
         wgXPx8CXO4s3KJrVpMfLaprrBaFmFytSrrizQm5L7AfeXau5v3h+RFJ8qurFdFapPnOj
         UIrXsn2472FqcLtIIO32R2UehjPNCQEmZSg01roe9+nWlW2//yxQU2g2FOrmzCIQFUIH
         qO5UcKnyOYyhNbr3wYZJFcKGiEjZeIS6Uefa/Vt3k1fbowNyxW0XudlBgexV3kpjqvgm
         RV8A==
X-Gm-Message-State: AB4q+uHDyX3IkEAy/kcCproQtH+7/wMSwxsW0WDzFqQqJ7cpuBga2G69
	CJHyqd2pXskaxNmf9uHpP5/0dIpa+H3b0IkQJfIZ5RdAJMTmiFVMk8TzpyNMwddX
X-Gm-Gg: AZFdTZeHi9qyVCEJQ+nZdQ+rvJRuzp2hIXXyJRi1Bq5yhUPXlIMDrbRXrAxWvSPTpJV
	x+mSxyHq6RImzFirMEAg2gqmWo45DOnOtejuEcBNINI1AuRd7BGBM8w5YbHnrqsbUTIlFN2MdQZ
	u1PbNeurh4lL7Yoyc38ytbiAk8fpXqytrttfCUD+X8YohMHCGw3RLQ9FiGlQo2Mip1MvZVIaw2G
	F9H6ueMqsvi6llJSA2j7tAF5Uc+occO6ToJnnn2lg4EHyPyZoDa1JxfdkD1j024aIz9CUjP0nYH
	WZk4GKtOOSBdjU/stYoGTg4KlgxZqk7FUyDFvxYUm6vjB9U+fIKmuQ074SGpK8ZZb8x7kslNUMe
	ug3ouQTFvF47VIhkPXYY1MxBZzOpTt/zRMiztUyoHNB58m8R4XCDYhfBbo73I0zXi0HGqXmLDNo
	k2Q/9aNhvxgXS52O/J+22RuYnFWD2YzyU07Fv1oM8afGQyL8q4t7xXvjDp7hChc2ZkzhMwQpMz3
	rMr578QZmiXAjica24r6ENtCdmbomKDsy0DhCAtpSrCFPmekxfDazmkDdqDmfmEp7MQgxGChbVW
	Qf5wobRCcKTDYEeg0IKX6lXgsD/6d3dj3ihobz/et1hVcA6QmCaII0SPoKpU4vWkM6TcjAMV64x
	DRl1N6IaCY5qq5O5/
X-Received: by 2002:a05:6000:2012:b0:4b3:e605:1654 with SMTP id ffacd0b85a97d-4ec1da7efdbmr4457543f8f.52.1797527498211;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Thu, 17 Dec 2026 17:11:11 +0000
Message-ID: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A packet can have enough bytes for a header while only part of that
header is directly accessible through skb->data. Kees Cook suggested
tying that check to the type of the header in KSPP #140 [1].

This series proposes one accessor for callers that can reject a split
header. It uses skb_pointer_if_linear() without pulling data, allocating
storage or invalidating existing pointers. The call follows the same
convention as kmalloc_obj(*ptr).

	const struct nci_core_reset_ntf *ntf;

	ntf = skb_peek_data(skb, *ntf);
	if (!ntf)
		return -EINVAL;

The four NFC conversions keep their existing error paths. Callers that
need to handle split headers can continue to use skb_header_pointer()
or pskb_may_pull(). No change to skb_pull_data() is needed here.

Is the typed wrapper useful to netdev and NFC maintainers, or would
you prefer to see skb_pointer_if_linear(skb, 0, sizeof(*ntf)) at each
call site?

On x86-64 User-Mode Linux with GCC 16.2, the .text section of ntf.o
was 5031 bytes before the conversion, 5063 bytes with open-coded
skb_headlen() checks and 5111 bytes with skb_peek_data(). The latter
also checks the returned pointer for NULL. These are code sizes only.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
under User-Mode Linux. The affected objects built with W=1 under
x86-64 allyesconfig and allmodconfig. No physical NFC device was used.

I asked OpenAI Codex to implement the KSPP proposal using
skb_pointer_if_linear(), convert one subsystem and cover the
boundaries with KUnit. It drafted the code, tests, changelogs and
cover letter, and ran the checks above.

[1] https://github.com/KSPP/linux/issues/140

Christian Sagstetter (3):
  net: skbuff: Add skb_peek_data() for typed access to linear data
  net: test: Check skb_peek_data() at the linear data boundary
  NFC: nci: Use skb_peek_data() for notification headers

 include/linux/skbuff.h | 15 +++++++++++++++
 net/core/net_test.c    | 32 ++++++++++++++++++++++++++++++++
 net/nfc/nci/ntf.c      | 20 ++++++++------------
 3 files changed, 55 insertions(+), 12 deletions(-)


base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
