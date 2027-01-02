Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906548;
	b=CbskLiZkuqTv+dvh3rsnb+llfq24zRecYXXlUf+3kNT9cEc7Chf8/NASdd8TImi4aM7M
	 FlPs53n/dA6inNFGH/vN1+l0DVx01msDUj91l9qy7AGBLnGaH7aoFKm7+8ur86ZZW+oZu
	 kHtqeBIq8+0CQBcUcTmI32JQ/Wgp+OyQbO2dJWJRY/Ijsdm+zgDbVfCx8lkm1YLi6Sf13
	 Y+5cmfDeq11mqiJQnwA8esbFi/dLOmjQTzn8448qIi6RiBfUZycOY0dDauIn6uZC6DWK0
	 wAuZsI5pggQh2Jx84yT+Y4B91p/+62KrqX/kCCjIpXxhyEZO1i7avAGnp+bdJIlaZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906548;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GLqzg49mSd6lboDwRyCPqsUmvjhywTQjvjDacN9G8X4=;
	b=5JfQlwpJxTHuT45VEVo1cC1N81L1odRLk0/20Qy+sAs30bTWwHR7tva4wSnKuVt6c7Ob
	 yCg6mfWd2vzz0CGanWsT7X4QgJm6C2fmT6VRsJIg406B8pkFNIBL9Co8+463w6akvWqTP
	 E/8qGxmTo+JmDR7tBB99ysDYql0qKg/DoSXZD5GCSUkl6cQli6ISr8+styGl0MZXQ3w0n
	 z1AICsRnmzOBPU9aNytKt0ZRN3IBqPDk5jmQsIzo4Tcm4+CtpvQB+TP1JevLSwcMJFsWX
	 yQyn6YmgbR3uJ/1EMdtRO5r2EBx8wkNMRptHdDDxCfQC7k8Rhp65q4jAvsHak/D+sUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q6oGiN51;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551D1606A688
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 16:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551D1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q6oGiN51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=GLqzg49mSd6lboDwRyCPqsUmvjhywTQjvjDacN9G8X4=;
	b=Q6oGiN51P+YLOeww0tug0nr91SSpUmQpfwFn3TiEG1jmZ7g3RUDBd5Wbv08fBP
	QddYfsOy5vb0h69nd/oFLzhgMkAsVDbplrxwyGUO3SpjXQDE+CZjxa3ak8I0gzfZ
	hfxXTAIBr8/UleZJ5701xWwE3KPKWUxb6Z1/kfcInOMlM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9CUIjlrwrcfSw--.52625S2;
	Sun, 03 Jan 2027 00:15:17 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: willemb@google.com,
	netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: [PATCH net v5 0/1] net: test IPv6 checksum extension-header limit
Date: Sat,  2 Jan 2027 16:15:16 +0000
Message-Id: <20261231052805.3323d1dbc6ad4919@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <willemb.35e1095506d1@google.com>
References: <20261225103914.2552772-1-shawnq1@163.com> <willemb.35e1095506d1@google.com> <willemb.21610c70be538@google.com>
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
X-CM-TRANSID:_____wD3H9CUIjlrwrcfSw--.52625S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw1xJw1xKFyrKrWUKF43trb_yoWxCFgEgr
	yktF1UXr4rZr1avw4UKrn8AFWDGw47GFyDZ395Wrn5Z34fXrs5ZF1DWry29r95K3sI9Fna
	gFykta1av3WYvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUbJ73PUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RXW5Gs5IpVgxAAA3X

The exact-limit and one-over cases are separate tests. The nonlinear case
checks that the helper rejects a 65,534-byte frame without pulling the whole
packet into the linear head.

The earlier Open vSwitch KUnit test is omitted from this series. The 0day
m68k report concerned that bool test being linked into built-in Open vSwitch
with KUNIT=m. These cases use the existing NET_TEST tristate, which depends
on KUNIT; with KUNIT=m, NET_TEST is built as a module and is not linked into
vmlinux.

Tested: UML net_core KUnit passed all 33 tests on the submitted base, including
the three IPv6 checksum-walk cases. I also built net_test with CONFIG_IPV6=n.

pw-bot: cr

