Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291318;
	b=h5eqXTl1zBgbHsiTX7vN86Rk9Sh3r8q5DUo/sIX6XpXGxbAh4myNz7seS9/0oH/v17mH
	 PPLo+dn2QQ6TMUSjMgROQfgk/Gx6wnCT4gbA5fb+pMNcEZN+gngHC58o5KFxOqr3DZFQW
	 oYV9hpglq0evBDQ/cycgyNV1vUZAXj3cumSsNrm10pYw5ipKppTpHq3xoANUqHM11lcDm
	 +ZkWpaDZ6enWkDST+p67p7dbnYVndUewoHDTzLvN9SM+B0nLfqCjOQQc9LcygmOHvqG9s
	 sfQKyldB86K5Q3g3fqk7GuccCZhhww26LPLiDoudN8EjBXsHDSaUYZbhEF3E0/bCQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
	b=tGr6YTI+/+42TyIfUnWo2KOo/BYsOzJO8IDdjK1+AExv/lAyiKqcN5wX5q2gJEzjukR7
	 R6imP8mykDEG5r+9ibzM15bYoeiugGvI2vduvlthTFQo21v4tg6t6Rs9J+9+BDH13Sqi9
	 muBUoEXM8iPww6wdK/wiS526z0jHYc/5W1j2oVyW3YpY9wG9wX+5LSJYzKBWhU4UsF5FN
	 yu1QUVIY/mKXVBHJksqfNXSw7w/CD3AZKPMqf3xIuI3R+ayrAtO9IhGGf+nUWOyqKinE+
	 Oi/3aLNbg0o7OPfj3MEuuoAM1ar6mLVMy5qGIKCj5K+k5i7vldm47GvNXHuYjJQIqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1BF60A3835
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1BF60A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso136413eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291318; x=1797896118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=nh55ib+ET9lb2Sn8TtavnvFOQtYBxydgLKPyv65upz5YdA7+aMPVA5ulI7uV98f0Vh
         1HSR0WwHMLakpRRCQvAfW4up1Q7M04uHXIq34BqRRODbPAl0Os4kqOQPwT2Ku+2eEQzM
         SJX/KQcfbuId1OKBeK7TEvPdWbXC6kkcinM68gEN+PZSLectsBygS1UdEfJq2TWGdEQL
         AHam+JTuESHkdWtre9HP7kzEex+EV4EdrABjH19qEiQ1uN0pw79ZogVdgOtBdmVsPx4L
         jZvih+Zv6pcMPwJwDSQcbh4TN7ZzrIUNdGPXvV1bjAwI1cvO06hT6gBkHAC2CjRtIx+2
         ePXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291318; x=1797896118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=HOsCbtuGrZNhYcCnuKLl72sOqKScldlnwNQKNlo+eIh7D7iXJqI7+8vClLIu5yHwmg
         qKUkydW+82Tb4lyxKh4LXhKDhLfQ4324XkUj8uw9FUZUy7e/D8tv+OY4L7Re1d1H8imI
         sBAHsrQOXrmAAmuLY7LD2Z/IkNZATHVR+k1tyL9x64p7L9cvHNhTITyL4Krvyk3bge8S
         ZEJ3b96f+g+lV/fe3j04QJBqQG5HBOwzHkd3OdDRUM+p3+ate5T84Cd/6nkgKgydAnk8
         Vw8M5G0yC9En76zW5BixISG/8/GCa1+zgqPBYXAxGC9YEHDXjH5o5DeqNiLSZVCMmtNw
         KAWA==
X-Forwarded-Encrypted: i=1; AL+hErG1THGQhEvYUbOUqVg9NARIWxscc8TyjMqhUI9JaKIW+c7t3yPfJRHgp8fsdqiGHwdkG65Dxrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNeqGuAs3Lv0Wni55g6RTUx4MwVHBdauqr42a245ze7c9RqJXJ
	ZEnPJG3fx0B6nA/RPwJiekKD1b41yQEK7EpEoK/2bionCHS4TS+cKx5iKtDsPq7ShBo=
X-Gm-Gg: AZFdTZczScaK3P0Z6ocFSUonzKhmM1KDPbHAmhlaUureLYlAHLt2HsenUHffCnmrBeH
	9THtK7920pYQ3bAhJSgoiJrkjWaeKLpniJ09GIttOkDvxFdk5aRfgSe78xnEecYFELvl2nzbGHn
	NN2h33SFNnPfU0StrYas8M9WYdbwj4oUjM6HoS1j2SyJ9M6odVTVws1IpXWz+5Y/02Y8KVhQiw7
	y9r/aqrlm55Pp84QTYq8yHCaA6T7e58uDzDCToWk5ZPWK2I3upg0UfQGBXKh8WFbHHdrWLVjfVb
	aU9uGor/tiP+R2UY//3eJD2mgxz+Z7t5OGzwrD8Vs0zwaUt9PdsQsz0Ovq5N5LdKW2OShSElBOC
	FpsUf2t80LnVWRc+CbguzWrSJcojMP24IWO6+8Zt8aV25DA4UOyScwsGnyxxePRwls8wHbUe6lA
	6AXxQIBNA6KS88cy1yxJYOCjd3mQz2hUpJDEhx8MHMdP9fQi8tt/mkZhNhQTxDeJTEChPppnsZC
	HGQsvGYiFl+M/Z0fMrdUan40gnYP2nVYyylWYEwtCNl5Rzmg4y0+cGxpfmtEWVRQYgxlPijFenu
	zEOi59tprBSgIDDT0wJuODR41FD08wHZAHBHRxMBQLn4SEjJH3qPbQKA5kWXAXyctRVl2kOgU0e
	HWKo82+oWkQ9LW/hU9vm3Ivq5Sa8=
X-Received: by 2002:a05:7300:2391:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389fc9211a1mr10895493eec.7.1797291317607;
        Mon, 14 Dec 2026 15:35:17 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:16 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 14 Dec 2026 23:34:52 +0000
Message-ID: <20261214233455.666983-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl finds
no AMT maintainer for include/net/amt.h, include/uapi/linux/amt.h or
tools/testing/selftests/net/amt.sh. Add the headers, and a glob for
amt.sh and the new amt_*.sh scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf09..deaa85000 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1505,6 +1505,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
