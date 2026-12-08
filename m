Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701229;
	b=YOsudVb4zeK7Q6EiKUxKWIBkLgUjp4PpanKsI9XmLN4rjppECF9L7bY0UQC940AUG042
	 cvEvIQE6xSmZMKXyVTdSbZhVhrIFLyRiCsbXYFQdY64hnrbuD5e2QVYcs8HsLhRMgme3G
	 bmkmXuk8jJfsBjUtUIJmQzgIE/4KO23VYey+g2vONvuB2hxRlgeQDIKbdrCNL9VdcE8KC
	 QCgPCKE/LzBFeKan9itJYQEoXGVd0Y9yVuEem3JUOwJl51G1i3TXjFf6+ARXTf3OyNwzC
	 tP98hezPp6FedRzKOIvVd6iqy/DCf9hJNwtitf+qPI2UkZ9TQLJ3yeuvYBII7+/54pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
	b=Zteb4zWrWf7XiM9MfBnYerR7vZ209hOt5wiNDCprGoLN5r/GcTr7TqtRMPPinSlV216A
	 Ja9i4c/C22Rvx/5Ego5v9IsGdmQv5i5mKrSo3uP+GF3C/pKv35EWKkOkLFNUQo3My9qJ4
	 KKBHtDSnT1MPQ6BzjJQGyimv1y6aR0clLhQeNRhML6k39TM2I2fqSZV7cTwvYyuZMlMdP
	 dZ0habDz+Uw7J0BIH6O+nYTyBeX87Ecd7CPGYUvZfeKyCuVvJqz67tWTbAVVbdsnqpy1f
	 Oy7TmgyO6jk+UqR0ZWLYpCGH0fodFMrekvXKsx0eBXlWG2Kcgfh8YKunV9KmUhGBv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/scmi70";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC5F606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC5F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/scmi70
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso5165303a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701227; x=1797306027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=Y/scmi70dGy6eSFYXYwft8uADMZDrpbO0JRPkMIYxU5L7b4omckdrRTkgsI+BCMxKE
         TQI2Z+PSDelNLIQTQIE2R2z5SGJrKl/41SoMJ1D46r104+EdIjxKesQQ4evrHa3e0t9H
         +USdem5jEEMtkA6xY+UR4lM2UilW67EzTXoQtmJMbOFkhTniPX0qsCFa2XQCF7hZGT4i
         RqOFkd4yGHqSDYKGcHDdIgjc9yxg52YaMqoUCx2AGPXSfGZOeLwiiukIjWVs8t1eRYKL
         cYi4F7lsBs9A/H+Jwb/QxCxRT0w4LQU5GMdFi7WTcQZrxccyaeIywhaDi0jSebubTCq0
         xuTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701227; x=1797306027;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=Z65aTYWul4hnqMQ+ZzNzyA7qQSAgJ8FnDOz8iLC19ZkUk1p9AX8JqYzxYtbUSun+xm
         qWPji3ro1fwDQJouCjW2IxTvwWR3N5s37d1tDIjtGZQ/n88X7Luoixes4sVISDZdnaO8
         4W70nXzhGLWf/uoWvdfDL5KTBsLsSojeN+60VNZaBvxliUSc4o8nVC6s/SMgwUlkrG8K
         c0FuOIPM3Xi3JemeurP/1gOd1w6axTLu9wqh4uyqlZvECqZgsJd8gHHe4BxJz+/4lO7E
         8R6moKgxrhvX2XrPvzEq5JHPqkj9bm99wQtOonUtzETSUYR9rK51FvdpaqBka0iRlu6+
         fAoA==
X-Gm-Message-State: AB4q+uF0Jx+Q1v5yMXf62EKYzQ5q5zCTSt3UJdIz5MAcivoQvGMX9cpX
	NKn0+vDdymgxtATEzW9y/v2tjEf5H5LL2NZt4FC8TVQtvSEVsfphwkY4
X-Gm-Gg: AZFdTZcyOYk20UuoM1Bicx5bsvDHpRLB8WsI5f/bIMfU1eSEHYPT9BKYQe3sNjo6W8R
	QtE6+WRlUoAILWiXSNhWjOssiq9hSjqo+RQRsR4Q2AP2Pvrnrk+T0YZAfHaGhzjMeDQrMUa2Gbj
	lQRUNGf61+r7NvSWBi4Fj27gEZzjiHB0ye7OyuogFp6kl+gyuJnoHEskjtVALzGfI7LuzM2spdS
	ZB2CtVD6CoErZndZfJLbrt1DEX5zzqGrVIfm1ViFHDB8hYkCQWZkfpQu5fSDt7+P1JxSwfVv4k4
	gHtWvlbP5tc3ygTI7zw/RRYMN02AoEbLImBqLpgpa1CcPaR7U1mYBt5+/HbM+MVti5YUKrUU7V2
	wlWkdGonJAmzgUkOaqVz8hY8dcM+P5Zw2RG0Oum+aCWIU1Che23/oB7vdRmiTGX9A5cB+4lQBSv
	AO2MBrkTciYskdalUj9s40hvPW6+R75sFiS0b/E7B/BNR7dY+ANlYI2OFjkNBJ3eahargVp23rG
	uYLCp9+5PzAas+2cKi0XNzSCyIJ/nM8L7aI9omdy7Ky5Mcl9e8zkL+DyCc4/6nzA5LLbDAi8g+A
	ejpnQemY+w2hKMYfD/PJ/0VF/tPtCW1cjfgm0C2UTZN4ODJFxsvVYm29kXQDSmwusIw8zR16eg=
	=
X-Received: by 2002:a05:6402:458d:b0:6ba:92c3:fef7 with SMTP id 4fb4d7f45d1cf-6bcc0d6bdabmr6855205a12.19.1796701227490;
        Mon, 07 Dec 2026 19:40:27 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:25 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
Cc: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 5/5] selftests: net: add a test for ip6gretap and ip6erspan with VLAN tags
Date: Tue,  8 Dec 2026 06:40:06 +0300
Message-ID: <20261208034018.216108-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com> <20261201005941.1536429-6-littlesmilingcloud@gmail.com> <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Matthias,

Thanks for pointing this out. I followed your suggestion in v9 5/5
and extended l2_tos_ttl_inherit.sh. The existing cases cover unkeyed
ip6gretap. I kept the hop limit and traffic class checks for keyed
ip6gretap and ip6erspan, and added COS checks for erspan and
ip6erspan (v1 and v2), with IPv4 and IPv6 inside, with and without
a VLAN tag.

I reran the extended test on updated net-next d61ae230f2f0. All 72
existing checks passed on both the base and full v9 series. The base
passed 86/100, including four COS failures for IPv6 mirrored through
IPv4 erspan; the full series passed 100/100.

Thanks,
Anton
