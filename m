Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993646;
	b=aJ35BfOwd5mHsDggSmHzh3bUqDNlE1dw/fyP3m2qUBwdthlkVqTUlvgvVGQeDNoObPXE
	 08+JydCb3LJwK7aNh7gtP7GN/mdSdcisNz/H80XLoOw7RIBzCXD93FHEmH3wh9g3LK2uR
	 46KiJWylxx2Hdir/BV20JECDIzt45esizJ94F/qpVXwDmkdD0h3K/Zi9+1ouFlPgFBcBC
	 a/hhMiFykEBmqdl3cWmbD2ZBThnTzMyRsx1EbaFaDtIhOxJjD7EyduHDagpGohUvSZhXF
	 G4woYRKUbmAxZnG3NUenh53Nq06SlLzWmJRAtiiO2uMylwEUH7KxfytU86gFp42xT6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
	b=qoJzusj6a6iNFoK/rzRphGoRLWJt1tRl8iiH6buIFy/jZC7qjDOwVj5K2aQA144PaS9M
	 18lf+FcJ91d2wSaqBtWScA7v5++P7Fu+aXP063TAh8va8jMAqbVaemRiNgVc6h2GMvSbL
	 IX1kBGemtKnLLQljql+0GofK+BQktIKgLlgiZX70ooIv+UutgDDMWW01e0IccNhq60ISk
	 z3/XKWpGjkgaLsIuNFXiSqnvnac44QrzJeNUvBRrHTTSz945R3rz04cgIJuJrgCvrMb0w
	 VOYfzZGPvGvEN7Xn/fkENqN9GTiomp82/S4Y5a8vwPzt/ciG2bbdN3QYI9nvPhokx8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti57uv+H;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC92606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti57uv+H
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52640e8b95so201272266b.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993644; x=1797598444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
        b=ti57uv+H8lVXWm+qYzL6sx1RVl655xfIx7Cvn8hee2IomMj2yYSyAypdrWEPwenR2x
         NCuNRXkKTbL0Bhm1owWtrcxcCboVOtceySH/Pzz10wuc2R7Hd7Ma3Nqn8kzLPUOEMpFp
         snQPdKu6eS5oPDZpKkwrZXRU6fPkA1WKaDrEI+eZ7nk2pYNALCvltTSXeHdnFteRKYUy
         6bTmRHKq9yWuLPUn0SGRwnqc4Cq0M/ZC+4CNbNscOrRNUO9Klz++oR2WedZ0tG1zd/7a
         0IBnoD1aLkfKnk89MEK9m0qlzsScFRrGeXAhMIE6Hkh1rGt8C22ocI5enDjGUd8mB6DJ
         gUOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993644; x=1797598444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
        b=tiEAb5vzYhKtJKHshg3+tDTl9UGFOAIKpiyyraLamdHW7nUiUEHQzT7L9m0sqEop+h
         dnPIsQrX50weTmFrIbmK3IwCn2VYA7+Bwds25qOmIKaOwtX93FGFHsKRxUJSQRH9N0tL
         wDJQMFs8N4inEO7rCMswMZLcFLtLkdhdyr0qPGMfQUu/rOewHmeIOmFsbSJna7OWV7iJ
         o93o5jZi46BVRrGU0dU33mrnBG9lDSgcBrhK/QlCtVFyRaOFzQs6WzWtGTdDY6Q7QIpE
         txxA1PQcDJtOkmbxsojYohKXp6t04eN7t6mRLr5EllONYm+NW91igvXypqerbb1FbqZU
         jpyQ==
X-Forwarded-Encrypted: i=1; AL+hErFWbEULPnne0JCsA9C8KVdvBU1EncU5q0wQf04BRMkjyct15G3ZWfCWAexB49u4RCRi0U4eOj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBg9BRdtErnDeLRDzmpFQlH4lej6myTbt9bBxomWcR2x8+VtoV
	Kg256wrVeqHwfPN2bfy/EPLJfPQN+hY6HWf0FDPD5qR2aoFjpRr7JBV1
X-Gm-Gg: AZFdTZeespoOfH9RAFoidE8GQiuFJxUsCS+WBNZoRjJmJheuc9Rzn//cjTtXZ0CbpWB
	qt24AX9bYBQq3cJId7IKvtf0p9ToVuQv8zpiEq6AOePvxhfpRe7YDciWo9vvRYQJ4R/N7Z+KT7M
	bfA/Yz1ob2d4hXLY1xNpyO2ctdpvwX63qURHpmcRMbSAwmgFiSYJHXdJwl+ePzqRSO0UuIfxxAc
	++KOcFdpbR0op9YjHi2vHImcrrSYN4vGMnhiTPRPxgomDv34w49x71jocBjByEvLdf1sM742Ysq
	uOgKh6UXW/ZXfgnwFQYlvmt3JpyVp86WowtJttxsAmERjiHCLWFTZIJfWYTt0KbBy+ZARxIWQIM
	r6Dyqq8f1+RAR380S+QQt/vfqAOHicm27ZFeJiIgGz3Th3xb5Ha01BrBDlom4FG4WW4f7ficCA6
	ftx2gIbXkIeMcZWFiT8NL4tLJ69FT1ZczHcA2bp3jh1XkMYJimyl7/jiYy0Z1cwgHf5c0wT7FcE
	/4YZMNrIXEhXi0h/iZi+Fe8OChNd+x/8QvJjaYIy6GCImIaRqC8oHZQExqjyA4YTsDe26eLQzju
	6ay/L9KZDIxLmQ6WNbmf4DqDKeBZJqfH7eJklVxGX0Y/heXyy7OUDmn081jGwI8isirc4cuYq6e
	i12nguLsiP2lt7lvR0qb1c5Kvqfu0yP1OdsjXnAQfQNDZ9vjrI1YLmCOR4PpI8tddm1lUae6Qyt
	bYtqRnLxMWV8K4BKLhehECKhrseeZMTY9TRQiJJKiXAATMTB6BkHzDUw==
X-Received: by 2002:a17:907:944b:b0:c55:4409:71b8 with SMTP id a640c23a62f3a-c55d1116703mr179741566b.20.1796993644015;
        Fri, 11 Dec 2026 04:54:04 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm78248066b.13.2026.12.11.04.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:54:03 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: taprio: fix race between taprio_change() and advance_sched()
Date: Fri, 11 Dec 2026 13:53:59 +0100
Message-ID: <20261211125359.1125315-1-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179699055065.3307.2322898148962065747@kernel.org>
References: <20261211120117.1091586-1-krystianmkaniewski@gmail.com> <179699055065.3307.2322898148962065747@kernel.org>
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

On Fri, Dec 11, 2026 at 12:02:30PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, [...]

I was reviewing syzbot report [1] to check whether it was a duplicate of
syzbot report [2], the replay of missed entries in advance_sched() that
my commit 7a48731e43e3 ("net/sched: taprio: do not replay missed entries
in advance_sched()") in net-next fixes. It was, and the report is now
closed as a duplicate. Together with AI, I found this interleaving in
that review. It is a separate problem that the reproducer of the report
does not reach. I also used AI to check the corner cases of this patch.

I did not send the patch on the strength of the review alone. The
interleaving was checked against the hrtimer code and reproduced at
runtime before sending, see below. It was not hit in production.

>  - Whether the issue was actually triggered, [...]

It was triggered at runtime, in a QEMU/KVM guest with 2 vCPUs. Two tc
processes pinned to different CPUs replaced a running software schedule
(two 500 us entries) as fast as they could while a ping ran. There is no
splat. The symptom is the hang path of hrtimer_interrupt(): on
unmodified net 08d0d57c8b4e3 the nr_hangs counters in /proc/timer_list
went up by 298 and 292 in two 60 s runs, and they stayed at 0 with this
patch. The taprio tests of tdc give the same results with and without
the patch.

On net-next, with a test-only delay at the start of advance_sched() and
single schedule changes timed at an entry end, /proc/timer_list showed
the advance timer at the head of the CLOCK_MONOTONIC queue of its CPU
with the new expiry. The tick and a SCHED_FIFO sleeper with earlier
expiries were still waiting behind it more than 100 ms after the entry
end (100 ms entries). When the entry end was not on a tick, each hit
also added 862 to 992 interrupts that ended in the hang path. Neither
happened with the patch applied.

[1] https://syzkaller.appspot.com/bug?extid=f8ccdac0a7eede0e1ae5
[2] https://syzkaller.appspot.com/bug?extid=e044a9b6370ed8ca9737

Thanks,
Krystian
