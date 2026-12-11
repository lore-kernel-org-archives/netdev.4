Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=JT5TIdWd8RdVwvbmhIHqSCLvFQ6951jpAMX5alfPwnZJ3d05VfsVB4Tb8HFWJgJiQDHb
	 wxgwu9DU75la4liymp4pYpJxTGbcz23p/fD2sFFycR30vYhGwSDhp7UyOOlvU8z8Y3m30
	 /hiUEGXVeBNzm9K95hY2UnaqducorC/CSMRAdkkT/5UUZirdAHLB1A9cUb+xaWPv3NAbG
	 +QGyxZkIFZKNVZwnnb0s27bbd8W0EdAD/uq32xReUGOdLaGJZtIlLnKqH8w6vxGV+IcG6
	 60iB0EjyakCBPJE5K348dd3v19lufCgSwWbe/OP4UDxumJk4iLoZyF5t4PLZtB0dzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=ytxoPYcMb8bTvJCkCp5aSDloyDFJRicn5NXSMg6blSJX3ATR3x7Q8I9iJbAP+1uvufZH
	 jqG11OKiMyJ8ayergCmVfGdn6HP4P8oz1m139PcpEtIaJ0s1h3KVBd3sw7eZRJe54WYv/
	 tHs4UjkG5iVzlPh8WqZ9u4tTitdnr3v98TAlJrJm8ddRXOTQBvwtTp9VS6eauV6NLA61C
	 RkzqbJd0aFnuGJW/tGoWAz7p30FumgEye3SG7OUM/E8Pe/f/OrFQKdKJV8AHgNq9v8Mxo
	 VDgqBzlgFUfLwnFhslUrlClJY/vYCZYUY6TcLHjulkFR1y+Exb9jNpyNwgHzhq3+r8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722D8606A687
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722D8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so504838f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=FJuKYGqFONjdoGawpofWUS2Nh0+u9KY11ntTD2nkISujL6RIseDlJdlKid5a1hB82x
         47OT8KnTGfNbir4zGzWSW1MGeUHzmWOOoEylA6j5rA/hZCv6jAz/c6o4O2/Wke54g1UX
         HTlBCpwcEyFabPoRjt9VFCh3LJqh7H7mXIiA3SZi87sxXqcIMaQthvsFio82Cwr7ZJDL
         CeSSff2gfpCSc/AcHw+r48Efakj5fozWylAXblpOEA+JcRWQg0rNkjOCsJPYk5gum3cZ
         bpVZfYDULuADOjYPE4GIs5znvUj+Cb0u7rB0HNUWf2lqrHutVlDz4M2qC2krzbX9VPJR
         aYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=JgyFG/NvZArUTiuH9gbrOxU5eh9PI4JYJCLhzyV0E7Mwx8GqpWCotYxddl189W+SnZ
         Qesxu/x4W37xmuZFhkIR2Y1t05aCQPaP6F1DmAC93F7z63Hjf0WZjyonjq+uJrB09wAY
         1DdPlT1cUKcGR6nWE11gikgzsfFssRYCyOvJLrqDTJ4HDC0BGsQz1FXYPtgYeSIfCrwI
         WFZmAt6n8+a4E8ufCKukrAm/DFc8wrgnaSOW4Z42GR/Jct6a7tXDsFVXVR/dI9sSELP9
         oxpdKcVK3792RkkA7E1yTTiUMFBLHbqFnchOz+AeFO2LeNFaDrmM+3zw+13bu2FaYR3l
         /cxw==
X-Forwarded-Encrypted: i=1; AL+hErGq1WINt+eDss7oHHC7WY6c1nr2kz8AFQDFYd7pliRDzscSEHSDJobMI38dRAAVDa5c/rkTaR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sOFfq5xJKd7omewaz0x6a3zyZHRtmZbYC3czgEjHFpUjLxg4b
	eH0ZaOkon7QxR5t95Q00HV3ei5kDUt/mOWS3eqb597c6TvSQ7FdWuOvd
X-Gm-Gg: AZFdTZfOGTGcIBwbY6LIUYzlE8MlLSCmTy6rYXh7hd8kxsAiF7KLvMdgzSnz2ydlR4W
	XTfHvR8LdhfFVJKJIGDPrGkpw7Q9BV7ZpYIys14T4h4ql7K/5TWt7ZB7v3+mJr3asLxbKT3yxk3
	HEucHeMYFMSdTqxYjU7ZskqSZqPGQWSdvBM7gcXvljvX/8XZ5bxUEE8YQh5zzO8zU5idaxR2AgO
	IdwYMNHW+89h7xKLUxXloVa7phlE3QztNcHNFM1CUGj46b1G3mK4RnrNMG8eytCZh+6UJxHqUSg
	jy8GUWXf2cMjSa4nDQxK4Whz64eIc2EcDBYiRLmmRohE9xZ3MbBNmBEQLZ++fW8Yc7FXfNXXK9m
	nDBYrKGxIfRQgdo9vTvTTes4/ZcurzledK2CwdhLKyGEI1S1m4qVIob1GFc/bn5lhWUSNufz9Hp
	kgqq+P/l/XP1JRV0dy/4f1Q2X7pxVPRaS76XIj2cSGUhgbVuBtljWY1b5whdUj1dagkjQKbBrsW
	524GwNxmzTneTB2JNekLGHw5kpqzQD4NUadhdkFcABOSPouXDrDZikfPo05p5ZBOSdDcdXhMso4
	afuP3L33sGLrh6NILGz6OUf93tmFqflqMGxSOlVb0e4i8GRMdwWTV3eN
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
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

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
