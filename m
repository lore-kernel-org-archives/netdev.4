Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377609;
	b=sbUePhp7+27OjoDZlyiuneBYLlZgB6zKQ1BcMjCew/r072rfwARc0gXijepD2xutpHH1
	 LTHaw21RRZ8McEgfWSrfFOeKaXxA+uwko7K+oF70wDGy32YUVqfO+U2p0vDaYOXAb3qKo
	 zwPgAmxQFJ1KPHwOmRlqN56+zZo30k33uLSmcn/VBrucsmR6le/znv48l2reWUeKZ2v8E
	 8bISuQrQ9Xs3CATg7SfEYA9fY+gjoXrQmxEX+DgyTCMMImt2uql2dQs6K/47NvWtaJXBL
	 wAv9q4lf6KrPA/lWmA1TCA5AgnMLP4AgRl8vfrdSgjobr/YBJ8AO70dK2YaQNnXLtBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ji2xxYTlGB/xMqlGYpDGPTNgipehbRGbAS8rhu0azas=;
	b=ebUNekPnJKmsXKHszhgJ3LL93NI0GM6W8xQRcfpew62law/SNeOpD+553kiAMZ7KMD5g
	 B4aH7gTomUeXIX2mpcEIbCM/ABhiAyiXzUS9nVXNxiR2rpnvZQ092KqGGGn+fhJS8++dj
	 zrI2gXLsM90Pu3gG82R3UiD9Ro2xFLvo8PNUbgBxnl0cFo6PNLnqcAxfr1If2k3Ri1Axy
	 LXYQ1Q9/WN7R+FeKBPP/CM3R6PEucViBnCfFI7+/MncnjprR0MdLbL1EfamzZxWblS0v5
	 cuMBo0s1Um3nJsNLuMfLKpuBjsFq+/Qeh5m4hQiXuGer1gh0WCGfvTJhelYngcaGYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTYYp9QD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FB3606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTYYp9QD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so316141eec.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377608; x=1798982408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ji2xxYTlGB/xMqlGYpDGPTNgipehbRGbAS8rhu0azas=;
        b=oTYYp9QD80BlM/+zKU+kl5wrDSn4caNy5U3IySVpJWl/kCjF9U+L/+7fh5BimlRzZn
         WfO8dhh5BPYmDh3Ysq4mga0nT0k+HDElc/FC/E1osnPKNZHYlEfmF4v9LJkUc4WFRONW
         1ZU5tjh7dMliuXOwtglt6GZojaabXSxLRMts91kGqMmmlmIQDp1fgIh6OjjjmTqIF7ry
         DRwbybz84bb3AURza7mBE7N1dJ1vlC2wIwZ4Hm1yB4RfGwkJLpkMm0UtIYxCK6aJrY8k
         zhigaRhB8tgv3dqQWHJyzNsuVJ6j4d4S+CZz0nngP+sxO++P5HBqQlWFiIS5b3ZpQT4l
         aFfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377608; x=1798982408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ji2xxYTlGB/xMqlGYpDGPTNgipehbRGbAS8rhu0azas=;
        b=EwEy0g4YGleYS1gJRUPq3sozLtKKFQxD8n9XKRYYPlrp0Q7LzORekaW4/S7REufiMX
         5sNEI2dgt5xpwzjhDRnScREvJ0CNDgV527NNBjE1my6Cciezh/ZZ2ftSeUO7WlUtZMtW
         3OXCmjE6Q4omjS2fsUFAhU2ppC96G50S1xsiVavWWOo/iUoVE3HpZrhjgvUdFzUVJ4Y0
         V8O8/yDaZU3MOqwhdKVhQkEel9s2fwyhlFr8PrHwlSjXmPL+85w9barAqOLsGsMmeKou
         XsIqMuzMXZ6OwTFMxHfwAtOjfzUsEd1XA4HYnvhyiqQcjpj7A+elWZKgFRnxzQvw+jL7
         V21A==
X-Gm-Message-State: AB4q+uFQnMFtCPrGok5D/581gM2v1Mcr8JFYKILf14hdd1es/PBCXSex
	S8LFhK8dXjhT1Q88+rW7KEBR5VcqEjF/zLkL8fq3d3Z1KxYxrwTXFiPA
X-Gm-Gg: AZFdTZf3qnKf1xnQJ31tTKNZAxRI6TBUtFCcLEjL+AF62d6qR2cUQog3VDQLSgRlbSd
	525UXKDT4vG3QRGO4BvV+Rd84boGLmTJG9AdzX9oC33qCkcu3WAB70F5y168lVsg9eq3+0DsiBA
	rWCrbFbQ//th4oY3GRhxziDKhPVjsQXvcTLmrE8CC6QYyNnVF6QXSg3djEiDuY5zwR++wVT6OmS
	CbHbl7JLxJfbdoWbZwYabVJnR/BvlDkMW4lfrapMYGZXeNsHToVJDA1Z2m6fHJ+jrDxg47s7qvH
	LuzjC2EdkMoAvfmbMgWCNf8/HrdpeS/6/NZ5TDOTZcBU9KiDe7AQTxOKYGdAle/tDFG7KcZo/SP
	wBNvSgEsu15PpU+FQjVF25hmArMGpyHbHXwXM15IZuMDOJMfAEwy0fkLSIqxIMvVTXUbPn9Qxcw
	GvCkinBAYmo8JsFcODJhRO0QfENHE51fBXJn8G8V8mERMPeKd0B4ZkM430t22DSZ3wAY9ozXBlB
	F6KhXSctrLDzwOTGSK+9LBgTfGSJfIT2E7v2PNqPyMS5SjCXoLXh8G/xtdd69VD4m+h/SvaI0xe
	gMt/mn9dYIt9gy1ZmUzpxPhg1m8p6C3n+gSp/bTyFpVvr3HXiNMMERKzCMzxLUyPDDA2ISlHs6j
	iEP/qFCzkUqu6
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38b277cf83bmr24042942eec.25.1798377607634;
        Sun, 27 Dec 2026 05:20:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm15487227eec.19.2026.12.27.05.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:07 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Subject: Re: [PATCH net] tcp: enable the TCP_TX_DELAY static key before locking the socket
Date: Sun, 27 Dec 2026 18:49:55 +0530
Message-ID: <20261227131955.1634377-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2ab3cd52-7a7f-4d6b-803d-a099c064bff5@linux.dev>
References: <20261221171904.1152046-1-wahidzk0091@gmail.com> <2ab3cd52-7a7f-4d6b-803d-a099c064bff5@linux.dev>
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

Hi Jiayuan,

On 12/24/26, Jiayuan Chen wrote:
> This is a nbd problem: it takes sk_lock in the I/O path while the fd
> is still owned by userspace. I don't think we should reshape TCP for
> it, and this only removes one edge anyway

Agreed, it can be solved in nbd. I tested Bart's "nbd: Defer request
transmission to a workqueue" series, which Josef wants to take, on
mainline a79543c10b20, plus removal of the nbd_reclassify_socket() call
that 553d28925fde added so that it builds. No TCP change.

With my reproducer for this report, over IPv4 and over IPv6:

  mainline          lockdep splat 3/3 and 3/3
  with the series   no splat 0/3 and 0/3, reproducer completes

I also tried iscsi_tcp, which takes a userspace socket and does not
reclassify it: with TCP_TX_DELAY enabled from another socket, I/O and
scheduler switches gave no splat.

So my patch is not needed for this report and I am dropping it. This
also answers the Sashiko review: the MD5 and TCP-AO paths it points at
are untouched, and I have no splat through them.

pw-bot: cr

Thanks,
Wahid
