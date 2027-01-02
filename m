Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798917425;
	b=glxo3/r97TkI8Ce2YY9cVLvj+gCNnDTGUI+sX/9KyiHxyqDmB40xevHBfmKGgoyEp28U
	 VrWOCeeyf16PNcr8MOB0p9ODS4GYY1sUkAT8U8LyKKIROzEcJ+uC1lp81QWEKa2IQftOi
	 y/XbI/efDjgaS+dxUwgfgK/tbdvs6Q32mUUr7guItFIYeB+FKfgirDOUmthDzfAGLzCrP
	 p1QflnuMGKmMXcT6h1zSSWaqScbCHrcpaSL4/GGBKxOtHGOmvq9kYy5ya+vJz+l7XSVuc
	 CGhE471e0TuEU+nrLYz97iNuZ5ZSLEKmq+KD80fIHo1ejDa0Obx5iVXQ5KdEP9tO3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MauC3gBoZ6zJU0MBKekVhBc9D0iBwxvoxxEoG10LZCI=;
	b=on8V3fs6UikcD0V3+f9cD+wG+5fn57/UGgoCvJFWmhCwbYAsSP3tofSrw1VhPx3s0GND
	 w426p9jodGRrOtyOxUZuDRE0Eh66t2Vbn0RlwGh/SN0g0zSXy2mi4VBZku8uc02qhEAdU
	 jVPqGM9RnXz282UvkJjlAnmIpVng8yE9k4PSPVNINjlxMombdwDdGUaUPkFfBNuln+INw
	 ScYB3Gmpb9oFSBuh04qby3rUcZES175D33X5ktyQWOtqC3mksrDxlb7PeAGwoBOGTwlP0
	 ZVrIptCrJdIK9HkzKciFpG1xmBx+qY6SAUjc2W/1NtusT73pR7AZr8Nm//WRU2IsG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvd1PcGv;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDE0606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvd1PcGv
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so1242767766b.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798917423; x=1799522223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MauC3gBoZ6zJU0MBKekVhBc9D0iBwxvoxxEoG10LZCI=;
        b=qvd1PcGvhewv4vi+6WnXQW1zfrC57iFi+m6CPd0ctSrQbPZ01T9PWsPwQ2kT3zLgYz
         MVN7zfocqX4EHeLSRXppM5UrA/5hnB0H76Hvkhql/x7ciJVrpPI9xcYQh5uMvOrj6uI/
         raSV0bObgQr05VgKRCm77qTxS5jYOggqP4D+b+Ew/l4a0KjGWLH4g/EcIiHC2wU8BGxT
         01+EmgH9HvF/TAGWfum3U8bEFhJkPsZ047C2Z9lroxuce3lnU/bZPkCe+oSE4EEQw6AL
         ccK/KVnTdkj/tsNvz12TmVo+IH2Q4WuCTwmDfBuWhrW3+OvE8k8yE/Kze7UrS8iyiWnt
         c1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798917423; x=1799522223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MauC3gBoZ6zJU0MBKekVhBc9D0iBwxvoxxEoG10LZCI=;
        b=eMp8TbPuCX6NIPv8abT8ijGACnyqTZENLnV7MxCbO50vyY9k26joDorrQWrUnNqagK
         JDMjq0J034zC9cicnyHxngtsBPgLNrQqj7CBiiNw3lv425seYqkzxy2kgTBqaB3nyfQy
         duwegVCfJXzDo3VUPl3LLYjSqgXDo+yNQM7JgyVHxjv3jPQxgExkKUvsAA4s0RK7HV1v
         3kRSXXqQVvNhApdM7sQFJnoBfBj+ODtILqBeH3Ae2WOHcn6eMd8gSbWqLLKhM5+Gr6IB
         yWjEFkRVkUvLmiTcj67khMfNvBjGgHDWXPRqjW0yCt2gAV+lP5prn66e2wdo5bqu1R5W
         9hGw==
X-Forwarded-Encrypted: i=1; AL+hErGul3Xqk49ijBDymkUxHIckXdZzzvomqRRqXOzbKQYltfgnEJa+TNsXkPfLiBEQxlZY6O9NKB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGo3X5bx4xKZfowIl44425Gxlh1U4VCbcVEW8Q82RUvFDw8wvD
	nRavJSAEL4hvBdOOR/All2UDy0cEemur3wvxCjaFgYwY4RzWIrY+3gG9
X-Gm-Gg: AZFdTZf/EC6UJ05MXzX2d3fB2q4KEKsZ131qDlmcioy2NFcVf2g3MW8f/1Wtbfdqz0q
	SDeAyvEavyc0F3SEIARsZeAF9SCg8YbgC0JcbobFcx4uSVeGyu+SGXBPyDhE0Q6lPXXmL+EYA14
	RMYQIM9lhtMoMO9MmReTi3neSZYnPnky6aEdGxqr6bNAw+kJqgEK/l/i5OR8w2X1CmMtpJ79pF3
	CYdcz1vjP4b69jSl5XmVjy+1cxZubKVVZ5nbaHWAYYVv0VlqiJJVp9kDR+QvfhXeqspXqCyrhPO
	c0IYEjKN2Gi8vOS+FWjUft7fIyspXhRp8naGPVN4rAtT4e/lA+QLYuh/F7VzUEOh0i3p8Xj55Zn
	+1dXadXpv5X2XBTqxksMwdNDUhQXWk/OPni0fqs9PyF1urXAoNEdgxU/Hdrw6B3SqAl78iyxZJT
	9gmmXgDTRr2ZKPvwPbigGtEsnZcwVXS3k6S57mAabcDGhxcYJ7U/Z/HilYOQXUY9erUN3tab+bm
	uruyiesVaqIPYy3+bTSkJvnoBtVbzflGvfBp0uRUkOKHIhyprOMgYB0i+8zd/t44VWViQ2zjNzy
	eXNtuZR2VKECTkAWvfO3Ne0RS5sqWosgI8anFwayVA/ZeKM3XloIBU3cWysL2Kp8h+u7Kn3+zKp
	L8HhzSxIbaQ==
X-Received: by 2002:a17:907:b41d:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c59ea82c01emr1927433966b.30.1798917423441;
        Sat, 02 Jan 2027 11:17:03 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2905sm1293379266b.36.2027.01.02.11.17.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 11:17:03 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: Jason@zx2c4.com
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [RFC PATCH net-next] wireguard: run crypto in the peers' NAPI polls on single-CPU systems
Date: Sat,  2 Jan 2027 21:17:02 +0200
Message-ID: <20270102191702.96030-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261023212117.3135-1-apasichnik9@gmail.com>
References: <20261023212117.3135-1-apasichnik9@gmail.com>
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

Hi Jason,

Resending as plain text with the lists in Cc, which my earlier mail
missed.

Gentle ping on this RFC from October 23, which has had no comments so
far. On a single-CPU router (RTL8196E, about 400 MHz) it takes TCP
through the tunnel from 9.44 to 18.84 Mbit/s towards the board and from
8.18 to 13.79 Mbit/s from it. With more than one possible CPU it only
adds a static branch.

It was posted on top of v1 of the peer removal fix, so it will need a
rebase once that is settled. For now I would just like to know whether
the approach looks acceptable to you: running the crypto in the peers'
NAPI polls when num_possible_cpus() == 1.

Thanks,
Andrii
