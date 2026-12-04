Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363451;
	b=t2NRd1X83kP9p/QgBLjN4b/pKOcPdOtsybCRNgnYpBOukJNrFdbN8d0cGqzK/GjFC0e9
	 wIrwaDkUGkQ71rrpGqthc3aQrMeSfe/6lO2r2FoQ1jAHJHdaDDqzqlmwpxTEd50K/uE/b
	 coCn6wNRT/K8FGOURB5BzeiHib9fKR0wTiAnwKbBBLmrgBnR5qpdiLdpcbsGk5p5EGNSE
	 6QtXmTdfQx7Lp/O5nz2Ik3T79w3mQvIPcFW2bzq6XuBNKoxV7pJOnoQw1g2PTUxnag+Af
	 1IKCpwz+4X3dAum/EyqTVhOBjVWJhpDhhCl/c/h+WuLXvx+l618aanKCZ+uWqd070RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
	b=oP7QFapt8c/YPpzzovbJh9nLV/uoPRznsbMroZJR3KpFR3sFvSmrKbzB/G2indPczotA
	 XwAMHberahS+w/bfPaoeKKOh7YywHBvixwwboxX17vd8rpdKT8Bo2JwrRqQ8cQfbd5MT7
	 zTKxXtlOlG3jj78RmkGJ+NgKD//V016XZxi9jwBXVxV7y/oobCMGvGFX65cPbpQ/NS7qJ
	 0xkM+SxaQgF+rsD0zU2fApf/H3DPnS/64AsdRB3KZAldWy1L5Wtq+MWKII4eIJFnM7/3b
	 /WxU2wcMEUxFATHgTSxu7hJRnTFsMOJsZFVN9hT6tXOQMzjCpN8ga8IH7gsQ0M3zGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BC8606A339
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BC8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-3872c47856eso164997eec.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 21:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363450; x=1796968250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=a+sEZGhEuwfgkv39sAKwrjIP5KcccCdMUODevih8BX/dVSR44fzNKPx9g+0vu8SRSH
         awjIkxHjTNSc+99JaUoEEqQFeT82y3RYSUZaof/hOWTs0J9FcpHxkpN8nYmceSwe8k4Y
         DZ+eGdlGR1S0C9k1Cu9atyGUqlhi++6HiZ9CEx5KpTCT3ptFhOBKGjhWOs+vtDJ0V8Mq
         yj6+mBhcyexdMPOjY8mVr+PBUHhRX/WitTYlwYDU4f9xERDYDufbXV7wei7mDpKmnr3J
         xRc+Kbb2V7FhZMRlpq3P9Hz4wp2qL5fjdJk75FO5nh8SbNFRevKfMk3lqiby5vP/OR0y
         R/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363450; x=1796968250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=mVOLr6gwqXSd51atA/mSfqIvaKewsIAXGqva0iDWTxnVTOvH8piTaCuVjLxGnz+kWk
         eWe5xPKwTD4mIkM4cK9AORZ3/SPPxiHjNilVLnLERNKg7APqMDT3dh21sgj6EeYhxrCr
         7K3R/aIYkSkeT5Dwt3PNIwcySI3w9K0BUBiLyklWYXJXxC4zdvJAxZ4fYrhW25BTSpOB
         trNbN8iiZMdnHBsmx4iJ5ZxuoFmVHGlon30fdtjvHj104Yl6GbCwifzRZu+kxCKSzOVZ
         eZ0mplDiTzwn/ylPtJmLVZ0mhL+Bpa1QNnoJo26RXoh/LyKnNa/V55JJSSdBk/8qI+Gt
         D8hQ==
X-Forwarded-Encrypted: i=1; AL+hErHRIpfzu+j0bkNqnRPdxeO71hZuz6zSyat+A6g7WAxTYvCr6+SkJqyPi6l3RrC9PKomj1ekxPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nx0gBc6FEiD4urxmN6jW1MhPAFFu/DiVH/qEejBuKQz1nV+uj
	UvX1eWGZGM+roVkKemczKUiiYe1FngItLdpqN1GMIjPLk6YuAgeIxcZ6
X-Gm-Gg: AZFdTZeB/PLsTW0vrdAB+Fv0O/XXJx0UMWltT1fR+8BtHPPSeoi5k8ioe14EPal1d3w
	jM1APhIrJpbLt+a9FJ1oZH5fNK7GCXy+Vl8xeYnne412TG5bGzE5/5bjhch7+Hb+IV/x6UqmuOf
	Q5LPaxar36JLecNz+nkoaVms3ZSK22TS7arAP1v72X1OfRpwbGW1PtL4+bM0hK9Q2AftiYd0ICd
	vrRhtKe5kiHhaTAH5lC5fJBPcMRu6Pn9ombANkJPVWplXJdX8BhDx0r99BOxAtHJc0XutobFF5J
	2Fd7HbcE7F3+BOOzpSrvss8CZqzuNiVEmAkVi/u4eE43ZZOLeEmrjaQ5P6gwwhsjD4HQFdkNGkD
	WhQ07vFaEF8PQFj0pcSNUOeHe5zci9vKQvJ/eylgMFgd+AK850rKmgFnWY70wIXuL7KyZGiFO/Z
	MHkoJiKwoG5zbEdmpJC7R6GMQNp4BsPJzyS/RuaHBaj0+gE+Uid4MQN5ispp+fc4JQpSAWM+F5s
	tRi7oO9XNuwxv6iU7jCxSPDDAnHyGdFqYlGDSLX89zIhZYRFkauVe/jMR6eQAcoeyG7XGS8SXxw
	VcAE/m9t0g0l8Pq1dRBAZzp8+cs3xMLacXL57IzgVuPfF3xXmt2yWxcb
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1213837eec.4.1796363450108;
        Thu, 03 Dec 2026 21:50:50 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm3745822eec.20.2026.12.03.21.50.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:49 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net] net/smc: close non-accepted sockets without holding the listen lock
Date: Fri,  4 Dec 2026 05:50:38 +0000
Message-ID: <20261204055039.1895267-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
References: <20261202175908.4136866-1-zhangjiayi1014@gmail.com> <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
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

Hi Mahanta,

Thanks for the review.

On Thu, Dec 03, 2026, Mahanta Jambigi wrote:
> 1. Say why shutdown() cannot race. [...]
> 2. Spell out the queue locking while it is walked unlocked. [...]

Agreed on both. I checked them against the code: smc_shutdown()
returns -ENOTCONN before smc_close_active() for SMC_LISTEN, and the
only callers of smc_close_non_accepted() pass sockets created for
incoming connections. smc_accept_dequeue() also walks accept_q without
accept_q_lock, so the "nothing is added" part depends on the state
check that 185a4caeecab put under the listen lock. v2 adds both points
and the backport dependency to the changelog; the code stays the same.

> One minor thing, not for this patch: after this change the
> lock_sock_nested(sk, SINGLE_DEPTH_NESTING) in smc_release() no longer
> describes a child-lock nesting for listeners.

Right, I will leave that for a separate cleanup.

Thanks,
Jiayi
