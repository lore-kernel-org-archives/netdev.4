Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878491;
	b=wU0M6m+XNRPR7ctKSwaY/zFT9Ll3/yw6Rz+jZO8QBUtozgjCNp2jjYTpOGhiqIdYCZ2n
	 xJeA6i1N5VfQYS7NxphNByxf4OjCys6k6yxxgNNVW9XbBtGMkVOGi4nJbNZXmpvvU+m5Y
	 ehpPDyZkf+fmVrCokRVJMPOnEWuWHVmYsh3Sm/yxaW7xKta4Xdy9rQK8yZKVOabJUljQB
	 pYNqPiFenc9Kx0CeAaHd7FKLPCzJMlxQm06H3LVB85P5vItraq2dDcOkbzm11T/RocUiC
	 OvSYbqL3dur09bnD9z7RMyKuFEU4Mh5kunQz4LDp3CzdSQiBnTpqHsdpAN7oeWhxw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878491;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22jMhUiBTZHw40Ev36IB3IoLerfHv6j7ZuyuRNezhxU=;
	b=zWKNEQ5VwJ9P/xxPXzCzy9J1M5pcjnBFwVTDioFhC0Zya3mVBJWrLKkCh5lcFlyqHRPN
	 w0wr5EXu24DXkYLmt4FCIYmRjPEgTaHDPaOb2v75xEU0QSI6u4IUOBHSYNhQnU6VO7m50
	 vomFZcBzb4qCEMUF+Shu+ipABZr2oIJ3/mwQnRPSp1wFZ1BNjBfDXeRM/BYlfvgkMaVC3
	 M6t6TLsi49kSowUVP5jRPJEJH7q2DVyFXSsBdKSqESDxH07dVuf1ZQ+9vi0lS9UVwvAGY
	 Z5+AncxDJPbZbYMZmEe4x9OxNBS9JNPdwWv9F8bY1QYwnsa/dWTyDLJ4PMBWCoXYQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZzT3x8su;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D931D606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D931D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZzT3x8su
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796878485; bh=22jMhUiBTZHw40Ev36IB3IoLerfHv6j7ZuyuRNezhxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZzT3x8su/9vNMu9zp7rViDUzZkh1a25WaJI/YwIqECeM93XSA3LVjyHugVe3F4GJZ
	 oKGCb34I4hgEOedEmKdOV8yFKgzNrXDfstsNQtcRfGDnKkXGh4V2YNsrxH1rMAthuV
	 H+bxx4r3109W7V4t55W87ZIXpgypNuzEPQ20nfsg=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.69])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id DAA2E650; Thu, 10 Dec 2026 12:54:42 +0800
X-QQ-mid: xmsmtpt1796878482temnx9he2
Message-ID: <tencent_037F74CDBC0B9DF7F91AA0DB4B633E61F807@qq.com>
X-QQ-XMAILINFO: Npv5yIQT4nxMbdBeOCA5J3+GBm5ECFkxzfloZ+GcCZYxqor8nwuEsgsOWNNkZo
	 F2ZwSETDNu3yx5nzy2egtSHZMs10s1jZIdTecsBtaLkiFesWey+6ofi/kyUvnQy0I+V5WYoY4arH
	 4rYqcTVYybDU7tzti7xzJBjNvVtfCr/8EkrxuHQYGDsz1idgnhnX72jhNhDZKcb/ai69XihnpS08
	 SdiARrVzJxpGP+e8lhUa69U4QDcFAW8YrTqOArdM5C+uTCt6k4+5NUums1NhGLM34VBogYFilbEU
	 blo0Hts3+zvPpqxOD+l5JDdiuLUgIGLfTcHF66RT0yRIyKOJ9Eu0fQGKUpNRFsuL8o9Tq9tBH2aE
	 NdFfrP3HcP/0OZC0GkZGLYEogp2LZNDG/4U32VcPaUiQvgbQkF7hVg8MVrE2ru9ndLuD9CtSajUY
	 fSwuQozbgNk4YyPcYAPbtNBS2kc0m5FixyqDnyHEL5mWw3adzRiuxx7L1sgQEcsiEPWwgS5sHjxE
	 OBJn8R71/LMOrewg0iWkE88HzARQ53n1mqVksZ8ccq8L6vOplc2CjOpsMx/Lj1NtYHy5MLIBVKEE
	 g5q4S2H14W9OMRfKM3oSdbX7thdQeaUeG13YSK31/X5Em1js7ec+/ZmW14lD2BO/rzrk2pOEibL0
	 PAEjCOiocrxGTAuI7P/BogNJTivukJtU03C8jZ9KCgrJbmVAb6dmYUi79XIAagV8/FOptXHIAaM/
	 1rFvHdprqpU8gulPMz+wOD9heAM3URC7gZOhwAAFXdJ8MYiDX2jwNXuaAE/R1HhiIUmiDK8QhsZj
	 RWu2WKZLQmT/+5cP3jSYyBOvkDmEfxWKH94qiCtkOO3C1CuEhQyw+d9hPBrInvGElhQX4nt4WGXh
	 YBs5vN3WUGf1G8NdvUTYIK4l4EPG4o25U+6gM6qKuecYtpqKItc5JMxs5Iy08USQrciIfnt1gJdF
	 41eOxCfKtB6trpGe+ufpq36iLXVXsl/YbCxHn1d9mUThz7Uudn4035jkpMp5LIiJsixhRjKT0WQ5
	 n/Z9qUAVjBO63MPZP9ovYSMV4UQaykoUCLwKy4ZLR5Qr5gcIT5
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: netdev-bot+sinfo@kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] ipv6: reject datagrams that leave no room past the fragment header
Date: Thu, 10 Dec 2026 12:54:41 +0800
X-OQ-MSGID: <20261210045441.3565-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179687592923.3307.4226780463469637790@kernel.org>
References: <179687592923.3307.4226780463469637790@kernel.org>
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

this was not hit in production and is not a syzbot report. It came out of
a manual audit of __ip6_append_data() that started from CVE-2026-53362
(736b380e), with LLM assistance for the initial code reading; the
arithmetic, the reproducer and the fix were then derived and verified by
hand on a real kernel.

The geometry is mtu - fragheaderlen in [8,15], which makes maxfraglen
collapse to fragheaderlen and the clamp set datalen to zero. I reproduced
it on 6.12.96 with IPV6_MTU=1280, a 1232-byte routing header and one
splice() with SPLICE_F_MORE: the call spins for 152 ms to 1.7 s of CPU and
allocates about 514 MB of transient kernel memory before returning
-ENOBUFS. With the patch applied it returns -EMSGSIZE in 0.017 ms.

v2 additionally moves the mtu - fragheaderlen in [1,7] window test outside
the clamp, since that clamp condition wraps and is skipped; and it fixes
the claim about the non-paged path, which is reachable when transhdrlen is
zero.

The reproducer is a standalone C program; I can post it if that helps.

Thanks,
Dai Wenjie

