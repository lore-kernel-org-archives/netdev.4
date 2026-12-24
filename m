Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097910;
	b=g0AvtTET/aqQtbIlHieATEvsM33pA1Kc/ILj9EAEdYrY7Di0Q1dOKBDXevjVcDCMMEEd
	 yn3+IZoplJxoHmFBdrRRNbjUQAwyYxD4HumhPZJnrcWOfVJYVBx7iQZqiCKX2f7F6wfud
	 p8ZzsNw5hecorCWaHEUJMOKvSPSNnjxgPpbf+xjtne6XoE8dlrmKZ+k8KCqGv8kbzbzjg
	 UuA5zNsudziJ4ZvmRv/mjTpTF1SNmXDChwhqS/kmKQ6bbTv5szpegd6P2LMY6fldsOU6R
	 LRERUY78Q/pP6+MQZTJdA1DqU3thfzREXOeZ6eYOHs2uU+Dp3EN1EGgla+3UI/kxxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hB8tuvMeXx6C6mSxkhqD8V8l4GPotpKmvIg5SVjvV0Y=;
	b=C9rSBsBedkxTgOjygjiqEYBtsVVvB07fJbQnBKk4IbmBoy5x9bCLb0SBt9bZOKvOq5eJ
	 3Gp6ZvFr1tujVz3McXz8SZLDiRP8+cregbCrwAg8NCaDF7Z30cF6f3Yx5MlAGuf7hq0Jr
	 cuRImmtVvexv3P76VQosW57Jv5sKc+Byn0UdoGmp7H+Sd1XXPP6DnblvL4LbtkcBocZ+x
	 gZQBxfxjElP5CGsrIsiGlygiZ6FqRPnDHrIiwyzzzSd7dKMeNqAkx05yRdRxNyu3w8LcO
	 1y816skEAAQcPRpTFgK03F4nvaXXS1NcBl5NrDnQUcQS1wCYvTRclKnjrx1fJaGwNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLpACUWi;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7AB606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLpACUWi
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so646646a91.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097909; x=1798702709; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hB8tuvMeXx6C6mSxkhqD8V8l4GPotpKmvIg5SVjvV0Y=;
        b=QLpACUWiCveRHfn4agohpVNLDIlaiuMV2/FxC7ZMb1P6uWBHMhuCX4LE52ztNWpw9S
         wQ2cbdwDFYywgMs/E2BHY1TE6C9aKJ1aiDoLCrwDatIrp/cxOxdCU/KLEltrbkri970v
         LOiY0M4titoLif6Wt2e+8TMshs/rG7RiY87CFVNPMAZhUZMESNiuOcQLDra6UGOf26ty
         tmmRFNFN8Tb+whUWLV8XxRolsE8OrwL4x2xBCWnhYpujGAtHgcKWufByFPmdopT9YFAv
         T0rnsU7we03wBbKcBStAXQizGtbuoQ/A0fCK3sN2PJhHh1xWRT1tCJnbOu7vmFi3rTA4
         Cjug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097909; x=1798702709;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hB8tuvMeXx6C6mSxkhqD8V8l4GPotpKmvIg5SVjvV0Y=;
        b=v+pUXcD7d2NPRpHQUaIg6CkLv7vv+GPvzJvJZyQUoqKlrC0QfcRs2jpns9AEFA5rhp
         2VJ2eWF5G4HQXnsIGoSP67J2U2nvaEjGypieGm8LcPohb0XeBp/vy/v/1qVoLs3k08Id
         SiB4Z9734pQwG1t76WEloO5DBhFwemh2SGSjU+534eTlAzKwtKxjY/O6mXbJiH/OFqpg
         GBDdOK5PejwVClcb1VeoxuRbSihMPXIB8Cz3mE7BLd5NKY71dYoe/XpQyi9nlOcZslnB
         um/hpvVUzS8f2qqYM01OwMeNrCYX3WWPR/rOb3BIUXd/YuBlAmcrz7xV6Wd1s00kWJx9
         bDTw==
X-Forwarded-Encrypted: i=1; AL+hErHzfesIdgfdwaqJU+jao7qZXgszou8YykyA+DQEjMl2+Ysed1izphb8YQ9+G939dvjXl9iE1E8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkwZYIRnmHSTWshqKsoC60Tr7b4fNhbxsHtBPokhKUET2DOu6F
	fmKbaZcMPxBJx/1GDHFSZtyd9hsTC0TXnG6kAQIOwhrbI/xDM1y/k7yP
X-Gm-Gg: AZFdTZeSim8pkXuwt7xrqNz0aXoaofORsmqpPGrnW0KjCbKUp6PB8Qamhaf+e28V48u
	DBapGg+uP2OYmwAqeJEgHh/AeN2HJp/7YUkgeJMn9JZ3LXmjFC2+EiBXlSSCh9A2gqrepGH6gu/
	ufzPq/fPZ7mfzO2UYHZs32I7uCtFRRqBunvxWLqbo6GV/WzOylnXtwP2afvf52zcfMEcie/K57d
	yTuyiLnWLBpVqsNduYhEth2CSI9owuLR0SYF3CvoJ8x+mS3FMmVHnSu7qm51mFHv8B8vro2ZLiq
	iPwPbbH1CsO+DZxlakwEUeUqeF0EZNY4GVDO/obmhjyRq+2BvKImcgGk600WbZXVlLNwMJMrPWg
	XA5Ydw/iw5PP5nrqYkqRvk3mWb6JtpkjRei7/GoTjqBPMNPzHsBLpBumI+B6Yh6Nz9BAxXaL/pA
	ZvmvH27wTKBUa0FkAjfDdAz3t7W7s3U0PXzU5kKKLyvzUUPBqrlgfPoLXLfiRp6iX1lzDp5FfW9
	77R5qkorQKK5xxrcvMSFn8rbW0+v1WxBIgN/j1cOeYEmWi/7mc5CnC+sUgMVdhJz91e/QjifWxq
	QmXH+H8YCGEcD1bHBsQXJspG2t3+niH9P8IMuPXfVVIWNgohRvmsVcfEiOTGwjTTlzYR4NcPoMk
	bdUGUbqEiongPlEEbq9kjeQ==
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr1695052a91.22.1798097909091;
        Wed, 23 Dec 2026 23:38:29 -0800 (PST)
Received: from localhost ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm22253758a91.13.2026.12.23.23.38.25
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 23:38:28 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org,
 xuanqiang.luo@linux.dev, victor@mojatatu.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject:
 Re: [PATCH net v2 0/2] net/sched: cbs: update all instances on link changes
Date: Thu, 24 Dec 2026 15:38:10 +0800
Message-ID: <179809789089.65377.4121650749180088181@gmail.com>
In-Reply-To: <179809767154.3287.14048464659333996960@kernel.org>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
 <cover.1798096720.git.zhiqizhangg@gmail.com>
 <179809767154.3287.14048464659333996960@kernel.org>
X-Mailer: git-send-email 2.54.0 (Apple Git-157)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The issue was found by manual source inspection of net/sched/sch_cbs.c,
not from a production report, syzbot report, or static-analysis scan.

While reviewing cbs_dev_notifier(), I noticed that it stopped after the
first CBS instance matching the notified device. Since cbs_init() adds new
instances at the head of cbs_list, only the newest instance was refreshed
on NETDEV_UP/NETDEV_CHANGE while older instances kept a stale cached
port_rate.

After that I reproduced the behavior with two software CBS qdiscs below a
prio root on a TAP device by changing the advertised link speed and
measuring the shaped throughput before and after reapplying the same CBS
parameters.

I used OpenAI Codex to help prepare the fix, selftest, reproduction/build
checks, and patch emails, and I reviewed the resulting code, tests, and
messages.

Thanks,
Zhiqi

