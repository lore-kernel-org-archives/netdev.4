Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342071;
	b=i3H9bVMOnJME/s9oP9WBMKGQZIovWburXhqo4JokzLEfEH7On1dgJAvL1x7GzhN1lBJL
	 j/78epJ5mXP89lKn00n755Fmd7ttzkYv8y/oX7mLb2oKVKbh0QvT5W7N7zkufB99yaq1f
	 nm0r7VZW9IWpQwXKhICFdu9muRBhXzEtBaHvnHUqx5nWDUCo3Ou3let191tmInvFZFsbQ
	 DN5Zht3QSw4hOxdd+6WflNBopLZo+cG2FN3d0eXlX27QqoIB/KJmKpkMzSNe76cD2ENq1
	 gNMIsD+X80PEG99Qsh+jlEmYun2IKFSIsNBwyUUvljkXPHEs2SpNkOeixnuLDMEx5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
	b=pXyqlRz/Z1KW26jB2nOgqnKzgxOYXFrFZQNTtDGKjCd4FuBik2iQCAd6JskzVlv2mPGv
	 NJb8whrCrY44Q43MiYQOJ+cAkWaFW01n0MGSlWtyll7FIoiB8ml4F4spM0h2slDjraJve
	 ZHwe2rL6vOlCb9NukFHTbFkkcS+BP8jLqOR3nDoMJxbwQAFLpyEzHuYvv/sP/OroV99Ji
	 a4t4eWAA5QXENm7wvx5KULhRQNdCUG1pa2sx43m1D0xSmou2QrWmB5VvE5HWBqXqVBJyi
	 TbfmG2fpNQPSuWjDCKNf1D+isd7nD1us+JeOT3VydPR2tjeg4QAX6cPBaHDHA6ywASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OjLm0110;
	arc=none smtp.remote-ip=209.85.128.99
Received: from mail-wm1-f99.google.com (mail-wm1-f99.google.com [209.85.128.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65B9606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 23:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OjLm0110
Received: by mail-wm1-f99.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso3218635e9.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 15:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796342069; x=1796946869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
        b=OjLm0110D1JSPoKb0oLbHrUhSsMpPnOX+vJkIUrrHHJYELKk7eGgILaNqNM+bbomo6
         sUHs3SEIyngdLKhOHUf/jkMOSk+gS3fBRA7aT8OMCGuMsVw5K3WYXt/vGRfs4y0nj9Yy
         8bZxAkowns1ret54gXUaGuLipvpt7U9bAQ4PK6/Y7X2kgGEXJLbDIid6CrVXUwRS+4Ix
         QGjg5GXlQSJyZF9/qNbvTjsUiIVA+ueiKPiI23W+r7m0DH0dpdLxFaDusRkxl6ebSAmO
         4FzvMriJ5xhjmmy/w8rcVCOFtwj0nfmVGOho//O3DDNMsY6s8kk1PX10zdxvS/kcX5Kl
         DRpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342069; x=1796946869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
        b=A4uGVNMug1OJNWrFnAPMheJkSnYT15kYM7scP8bwZeepAaM7VAKUK7k6SvlQrFat2R
         joNEEW3Pcuc25p3z4KS6Pmf8wiC9vaapdMzZzdzGHQ3I58bUcmKMCNHrs8nGrLzfgLxb
         +4BsC3XKXtQrj8Y5e8r4wHKep33SeXTe8rAaxTO5fIWN7KOJK8VnnPQ//m3dT3IPYYdA
         XLQmUxhYOfWavHIk8bg7HZO+Wcur/ZLHTz6ZpsNqkGoiQqW8KOcomPiJSW/1QRvId15l
         Vrczc5inX3Egr4ak6cP7Rc/KvFR91ScwqMYIUy6TkvqtVm/Y/eHa9w8G9J6TW6JzB5C/
         O7RA==
X-Forwarded-Encrypted: i=1; AL+hErECcuoEw/U3qT7NjbL//souaPC4JnETAZm4Gi4U+V0MoOxQrisj+DwjvfOt2PGox2FMAQeV6uo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rxzqzN6vYbkBqqcqc5O37tZTh2/3oZ5QpajgeegbKsXLN2FEV
	eOyAuGHReG5WK4RAgR/F/tJC2T9o7+w3do4y6NpA2pwKTtA/0mCasdvDkleFfqT5bXQu5OCtQUQ
	T1iRWPeS6eP7oGkPeWH9mDXQJMSFcAca7Dj3i
X-Gm-Gg: AZFdTZeaMRUMewGv1QFF2dnYyBtb84F4tOOOZabVtyWjPbBqx9xc16s7NEvLFcwA3qa
	ohIBUgmkT8Qb9DqDegc1srgUgBC+hfz8CCJGxhp5gf7S9HDf8W0Cp2/3fyi9IEXIYNWzdQPByxi
	x2X02B1Se0lyGnFVECnWvlihS4F4f/h59Qh6ij81FJ9K7ZQE6dIgLnU7yuXU5cHKUpFGRV7YOP9
	DxI4MZvT3HnHFMgJssrsqeX4iXHECvf2arvnfei5j+FTfsV8Ayo9j9IJRl0VCZjgzt2Zpy6iZsa
	LCzrSjhpottPxjy1ophKZzVnj401zJLojlpewJgM0M1887iqK0/hG2RTAl0MxLXSfmvSqkppULT
	5ouO9/ZqHn2Pwu163TBoFD+pQpydff1mCHjz+8Pw=
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr4753685e9.31.1796342069239;
        Thu, 03 Dec 2026 15:54:29 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbe01ac6fesm13951465e9.13.2026.12.03.15.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:54:29 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id B4C843416C8;
	Thu,  3 Dec 2026 15:53:57 -0800 (PST)
From: tmenninger@everpuredata.com
To: leon@kernel.org
Cc: bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	rpatil@everpuredata.com,
	slingappa@everpuredata.com
Subject: Re: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Thu,  3 Dec 2026 23:53:57 +0000
Message-ID: <20261203235357.2432465-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203201026.GB31440@unreal>
References: <20261203201026.GB31440@unreal>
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

v2 is posted with the IPv6 source address fix and leaving Chelsio for a
separate effort.

https://lore.kernel.org/all/20261203234720.2428689-1-tmenninger@everpuredata.com/
