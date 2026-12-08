Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701237;
	b=RfJLu4IX1c64BOJeksFHcj/Gq4GJUuTP+Ea0PQRCwZOG6XbOkYl6nlhoEvOGRGNvt1LL
	 4h8yA+CEZNo1xbNiYHzhMoIqB5vXCgapbs1qSpftpCHCdxzTsXLyWz8NF/YLK8wc+s+0q
	 Q/V5zINw1qG4+ATRtm6JmwB+NqFFqErq66OuHnZgMaxOdglV4/OW+TWMr59LtTyCbQhOd
	 OdDO1rnAG13BPIarIjTduPYg0UurkazomwzNGTKLV+WJttZlPZmuul4eWt6jjuBdcLB6O
	 36BocvGPlerf3ajjOg0dJRfLqSnC+A5gJGE6cHMCijUcp3/FP/WRXRry7r0cjfpMdWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
	b=mZD5v44nm4ujcPvQwsCtupb1XUJroiW+PtkLcZEErqDJRAabIQRejTnbwBH+EazuS1Gg
	 FAwFFobIZLrz13Z+sICoE0v+uFKyKYtEEkqNsj4woHLmh65uH19i0vQlsL60x8Y3JkWOr
	 8GbUSkLwnF745RexSgWOP7vYPIZHS3BLZr9OMhVR7wL9tLeWztjnGwRNh5d9DEq0Rr8D5
	 x2fzxx1c5TUHQTqY43UJfpkTnN+Wl+gh65u8MaFM/ifeqNs2Egh2FyQd4x8Qlg4Gy3jYm
	 qrMs0JkHAQ3HFKmWg2jeiGaeEYZb16clIsr73fxAMis3M/cjDb0rawKp2X0E+EWJq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212A606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4212A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so4500733a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701236; x=1797306036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=x366sIs2oE2y9+EQqti+I5Hm4wvuRdz3DYH+ANB9z21NRIHzgkU+ZaakcpeHuAL1XO
         x0Es5LZw8Z35WzT5ZRpeL7+mV3xeqkLjOW3KRpIfLmgA8SstAGzNk7xSK9sI4pCkHSFB
         tG//diA2eaHVsVgeNGX9wsRfgL/r7YP4QKwMXvGy3D/ZCVDDHmQ2C177T3J4TGUgabtz
         c9hpCzhH7Uj1gbe8gJ4Qv1t2xGjsse9IdxAmbAbVZhME8Xj1XEAJgBZC4FNfkGW3TxY8
         gEz3apWl/pCGjC473qOdKjK0rvY95+AJF8IKM/Em1hr66fbaPB123CCNDToZiMlZ1GHM
         fTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701236; x=1797306036;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=x2rhDsujIS+0YylyWXlK13yZYTnu8eQiF5v13DdRiIbbZml2zjSB14EirEUgkE+4LH
         4F8HasckJEgsn5jnBVPQzDilVq4WxGOb9nllKpQW5vKHeCL1koFGskb+Goed8M2R5Lq8
         CIg6vYHpYdcDElOp4Yyz+GZzRpKo8DWfr4pcXRTuvjDnJU1vnuPai3F7HVjmoNWc279G
         w9RblvBdSKm/48WxfFAbzpMpSV+3qmsQtJ7bJil0Rj4ThG1I6mtPf44TiKMoV09DQ1xV
         ZuF/9GTmpXW5xPAYdTv9t9Iovyhf7RRgm8yHKp2UmgSYzKxUii9mPQJw8e7kQ/L5ZaVM
         Cy2w==
X-Gm-Message-State: AB4q+uHj8n4vn1IRi7R/vHgRcetvd3Tcq5KJbfpPLMPnRPXJEPiZxOqe
	bKh6YaJrH3sqW285RHdl2DZnY4bVQf1PbwCJbDa2Cf2lx1obsHNVESl6
X-Gm-Gg: AZFdTZfsONMfKgUigY3aV/yY7ZxUPsSCX0Dvrn0/RtWPezfbubVuroIJxYR+BDUCN72
	xL9SAZ6IZMNOWkqdsRZmF0+pm/UZgn9hqGCBaPlym+OEuQRc5XC5FER8FN/qWc99MyM7ulbhPzR
	GJkcPTdTNNAI9jWTdy8cOBexzMrzejybhMDPWLjfehk7P94ZSN5tpoJkOOIzdyveMtSJGGcKTPM
	3TLz9A1/4UJRKuZIjrk/sLqAjvQPWVhhPX7AMWT79y6BLUwKAZrbH8CrDO1uCWLO2nyltwxLKXx
	2RjK9WoUkzaYBpE3l4mI7Aj2Nm0zPnK0gKZHmen1THcBJtNrQcOcMD2PrUBNSZXyF+5wr2fm53y
	f4N4/xxsut0iptZntxOW4ZbPrBVPFM+gzu6Ka7geiKhHdZcWEadzOUP2OIow3U/4PYK4J91Bpc4
	AEhdzWlt94mix/rHd0zbVuYZmlvsDfSTNshT6E1S+OHZB4XNKJdY/pPNEGf/K82Apjat+NT3J2g
	wjm/awwXqmkudgpu+W/kdX3K0pnzT3423VUn1hzTA2/65VZM8vVCMh7HUSsqFspMlNlZdDZhYnU
	nLBJiP66A3qhcubWwNRjH7OsU4+QmcG/25MsErPfhI1ku3x8mEQLVbDK1pPNBZP8GUlTNiGzXA=
	=
X-Received: by 2002:a05:6402:550f:b0:6bc:a8dc:5503 with SMTP id 4fb4d7f45d1cf-6bcc1d0ad71mr7254315a12.13.1796701235648;
        Mon, 07 Dec 2026 19:40:35 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:34 -0800 (PST)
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
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 2/5] erspan: take the COS from the mirrored frame, not from the tunnel family
Date: Tue,  8 Dec 2026 06:40:07 +0300
Message-ID: <20261208034018.216108-2-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630153945.3146.8297999303296790417@kernel.org>
References: <20261202123613.1708463-3-littlesmilingcloud@gmail.com> <179630153945.3146.8297999303296790417@kernel.org>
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

Yes. I reproduced this on the updated net-next base d61ae230f2f0
and with the full v9 series. In a VM, tc ingress on a veth mirrored
the same QinQ frame (802.1ad over 802.1Q) to erspan and ip6erspan.
With inner VID 0x4e0, PCP 2, DEI 0 and IP DS field 0xb8, the expected
COS was 5. The base gave COS 7 on erspan and 2 on ip6erspan; v9 gave
7 and 5. Changing only inner PCP to 3 changed v9 erspan COS from 7
to 2, while ip6erspan stayed at 5. The results matched for inner
IPv4 and IPv6 and ERSPAN v1 and v2; the capture verifier checked
all 64 mirrored frames on each kernel.

The v8 commit message overstated where tc mirred leaves the network
header. On this QinQ ingress path, IPv4 erspan still derives COS from
the inner VLAN tag. The v9 2/5 message now describes that limitation;
the full series gives ip6erspan the expected COS on this path.

Thanks,
Anton
