Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510894;
	b=2VDHpyRs4D9KMb2mW0drCHDcqLCduXjsnvZf8DuNuGKVX0WmxNOeQ8wHV0HpmBQqbvtT
	 Wt8R4kVIYYHeGnbUnarOeCSQPWyihpNVyrjzNjPphL+CL60ZhpBtvQQ5zyyKpy1GTWuS5
	 69rxYj95ve1tEzXrthjNtHRZhwP7RNkrynMaC1KZ2K/L9nyvCfuVZ1u3Mw854tzvRo6kR
	 b3yYYUTUvDul5OjKo9SQIEx5e+o+sNa5fnKWV1Mn6whyZhQqnzaXcWZQ89pAqIN/LXJ1+
	 MgmABFktBdRFFkhSQEXfjD5aVLcTdIT6rNSvYHvtHxEbRosUa27eG+fy7GK8/j/MhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E2qp7xq2tYGu+6CbYqghPNtjTgDfD2sN2T1sD2mkgCs=;
	b=R3H0VZOC/7HdInhxIlWjLhBjOhyV+A5ucvkmzv2Xn4xJZJnKrt8Tc9yNNLUeWqNCy3F3
	 NHx7RkB7OSjs0kRsm9tJ6LVLYSRNAMV4LrKZaHXKoMQLF0Nsf8owkRhn0vQKt8oyw1asd
	 GlkB0XN3xXjPvWyi9ei9y2w72Y0gumr/fQ6DUQ2OagKxmydE2p8+RrI3NG6WcRWHqJIM8
	 4YzUP+KoNKfp1nWtWR+92MK780nj1PjFtTzzZgvNMLwjOyfFLWnvby2+kHR0LKqikUwQS
	 N8QZmwwsw3FJAVxP1HhWnW6Fb4MhMC6Yg5bpRd9VxvVMgqBRmdi7rdliGCvKWnWI1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eom1S7oQ;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D9F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eom1S7oQ
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483d290f398so319161fac.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510892; x=1798115692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2qp7xq2tYGu+6CbYqghPNtjTgDfD2sN2T1sD2mkgCs=;
        b=eom1S7oQ8Oc8LSezEL57PnhUiaE+bMQ/O7aeNrqsT9dD0QMv9Fb26pKSRJudHUjxWb
         kCr71qvdW6Cv9L82thl3qeyyYVHTKVw9qRGbWF5JlE5hEV5xeAsenH+mzgcqR7/WNLOY
         BDcDJbWvtp5n9bJ7Hp52PugxE2vN+Itj7x+QTo84Gt6rPgA+Uh2eaJHZdXWN9/+hJf5z
         QZm7SiuBliVeoiiU2ExrLy/udJcIhKl0T7/EFLojF1Rt+k3YZsmzySN789tfUpG/L48W
         mc+Ezl5zf8IWZ4NBl7BvlOHos7GsfV4po6Ti2jlx7R1AuafVz7BK+njoZEcEIjMG11+z
         AK0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510892; x=1798115692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2qp7xq2tYGu+6CbYqghPNtjTgDfD2sN2T1sD2mkgCs=;
        b=Yv0Rp89det4O/dhpzOoDXUn867UBDogpv2I5nzLZW19TOK1/QjaauXyK8pptS1mvwp
         ier8uZm2BAcQ9bUMBcQGDWRMgXrULb+jYGPseI/Rkzyn8OfuPfAOZmYv20K7lAn8i0Mf
         ae6yDuF7skBfbOSePxx/mCa4qe1c/MyjXKo+AylD1VdLQvvsVqHfaN0TyMrbVla+3rwd
         RO6yZbPYhJGezwkC9oVxtL3V8LkM4C1k6uLUWeNfZcwABngKihlY+4x3FjxqF7V5UksY
         vS/x27q+gVBmDSwVoLQNmxVW9w6gmQsOM0nBDy6weRyNqs8Gwj6pgz5tLp/mBVI0M2gE
         Dr0w==
X-Gm-Message-State: AB4q+uFiAGxibI0ukki13m0Y13egmkwhbw+SdcVxoAyjWB7O9HLhP989
	SBNvqUNus8GgCeKFSc/ZMNUH2gODA0z3Ts/DnsA9EoB+i6XuHjyaJvB/
X-Gm-Gg: AZFdTZfOiG/ULtjpmOTQCEnIDtov+taaYWQoemRrqOhTNaVvjGSbN2IjnlawHsSQHeM
	I58w7nkEiuG6Sog9RHSXFveb2FFQ1iqilDZAXAZlYMDByLTDcDe6sqi88LxjkzQ5NmOFQHP/Mqq
	iwzGAp9kSgoSvNxFjG/xuoxGepsh8JzO2bG9QEk8eYXevdhMW/wztDlMlqSTjCDDOr5b1ac25Fe
	Xuy+QhvfN5YiZ7rfMCkaVM0PHqhDMuBKMRslr0IUluvT0lUvYa8uupCA04Qt7XXqW4yO5h3h9ZE
	dNzE/X6czXRcpovI2d7gh28Zi+lj6lznr7EnsNkjuop48XL8wEemkE67itOQzhqxO3O+B8udkYs
	kIza2tLG9VZ26HFoEnWNT9NViLFXcIT4HwJiRbynZvLOcQj1R08o0qz1+DhC9P0tXDmJ0hiwm+j
	YzhmK5u3a9e68IT12lVTOgz7jgLx7KChNR7hE6qQo+yKaH8A+uj5LP5WcnPLa5+fT6AeH4fjhhX
	APec8l1GV3C27fgl6BKWT4vS7yggYtWSFI8CAClCzpBvdIA74xXMwKUQRFrIEfE/V8ElfZOEVrh
	boPqLQ+nbE5+WHQbQeyVF7x7PUO7gt+LP6xRJMFbk90jM3r/28XhDyjXQXdl/n2t9M8cYGQzrXE
	Om6P1upWaUkXGV619KmlW5Dr3B039YTv1DRKNhAz05Whn3k0Qv806i9W2hZWzlWuGYf/z+dd2os
	22BGwI5KuXj0PNMHq1+Vx4A3pWHvZjdtwXLw==
X-Received: by 2002:a05:6870:e96:b0:48f:e290:252a with SMTP id 586e51a60fabf-50c8d368350mr967575fac.55.1797510892484;
        Thu, 17 Dec 2026 04:34:52 -0800 (PST)
Received: from runnervmdxvd2.3b4wc3fagohudi4az1glf5o5me.gx.internal.cloudapp.net ([20.84.150.208])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm7315393fac.5.2026.12.17.04.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:34:51 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	marcin.s.wojtas@gmail.com,
	linux@armlinux.org.uk,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH] net: mvpp2: fix fwnode leak in ACPI fixed-link check
Date: Thu, 17 Dec 2026 12:34:50 +0000
Message-ID: <20261217123450.2574-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179750950972.3303.10987568700814274904@kernel.org>
References: <20261217120926.2743-1-zhiqizhangg@gmail.com> <179750950972.3303.10987568700814274904@kernel.org>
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

Thanks for the reminder.

This patch is intended for the net tree.

The issue was found by code inspection and was not triggered or
reproduced at runtime. The problematic path is the ACPI fixed-link check
in mvpp2_use_acpi_compat_mode(): fwnode_get_named_child_node() returns a
fwnode reference, but the existing code used the return value only as a
boolean and did not drop the reference. The expected symptom is a leaked
fwnode reference each time an ACPI port with a fixed-link child node is
probed.

I did not test this on real mvpp2 hardware. I only build-tested the
change in a Linux container with ARCH=arm64 defconfig and compiled:

  drivers/net/ethernet/marvell/mvpp2/mvpp2_main.o

Thanks,
Zhiqi
