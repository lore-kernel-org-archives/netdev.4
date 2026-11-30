Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020989;
	b=CC9vHOCm8Aov4IvM4NBH6fZ9coUuxSSni1Oqbn16X0aFAEAjNStSJDYQCH+zDOKq1TKN
	 aQPVjmBInotcb6MwejCrk1fd2ON98UQOpWdfVujFEsoLYfhL+S16snygle/dzDW198wyu
	 S8hM+L9IJ8wIUWoWuYuDVfhGVKHeqMGfhfwjlcQVx8zMur/Aq2qun7dzp9YZHkk96K/bg
	 +HcNc1o8b0Csrwx8e6Gz/GWT0CYX++vSoC0ZCk74qBpb09FBEfqbY4EfJX3rVPvmg80dr
	 c1YXFuR0Ii8q5hU05DuDofRFQ4Y22a9d/rjjlWLph3XDWnRo9bU87PmJcW9SxtjJfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=y+Zks1A7/GoFF1TupWCs4Fq+UYytCxYDv8ehroT7DOeZ/WAfMqwNF8c4thAzNfVz3iHk
	 X8A2JT1WtZFgjUHyXJyqZadBzm9s7hUL7lhaTSWVxJe9hKcN7sEULogJe2+E8ZNhXzq/n
	 ExGW2grQnZOjaI0Fw0ZtrlWMeGHK6jW9i1apuplQaB60veFiX4MZfWbrJBKhwtmA7lGaI
	 jXqVNmxRp0hpyoVEa8FjpbwQsmdRA00aByWea7I0hNIFf5BGebvUtKNpTis9g8UBBF4ky
	 mvw0ZEqiRWeCWNMiHWhWCXMs5Oz+GRN7q8mvcPhts/Xv6g+Y8cZqoH6wO6h9p/xck4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EABE60A3821
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 06:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EABE60A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so14901931eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 22:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020988; x=1796625788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=TA4rcLUIuoJpVJmj0Val12fSI5qEiV1YNJDTxE9FgEDIbv/CHi+3FKYvHxVxO/xPIk
         fbsl/8yF3Q+gGB1BOd6i1YJlSeFLEkBxaUtHcPsW/cfNaY19lf3VTuZZFVdH19gu//7l
         GtdyDArBkHyKZx+qnw1AGneUsXsuf3IjQ9pXSpl9dGKDXKyQg5PLfwRAzT2OmIVFKi+Q
         ciw32/ScS4dmFzEOnRTIZhC4Dfs/s3y/j+PUcnMaPWEL0i3SyrMiLlm2bmw5lhWujphr
         v9Km6OgPxz6Cg4rfXDHYvX9ngM2vfmHqpbIyJ5roHJ+mFQNwfx300pH4+MxMY4rodRg1
         yomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020988; x=1796625788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=EwTXuRin5O4nrDGvU9YNwuquk/CK0bCoag7wxjQ0hLB/07NMs+IxL4ULEff8xOCt7J
         rNd2Xw6GI6k0EJAAHNr6V8k6QTheUwk2dZn6oLJKB02oEfFv9IzEF6Z8O/MZQgCV+3wj
         Fwj2xo/DhPxi57DWTV1CyXYBriNQxP2e1IrKT5IHrrKvRQnY8XuiSHzI7pH4ryeTmUDn
         4VVgx8b67c8Z3aDD+CBB4+OB7PCZ8jHnTKdhKxsx/TKhlWus94uL7d1VzZCncsXWWHvI
         Rz/o+jmJO/YJYei/yMZMdqb1R1r4UKE4PVaaXuFzL3Pj+yIQtHbFXFj7vNqs0Ih98Pre
         Zhvg==
X-Forwarded-Encrypted: i=1; AL+hErEmzCPcTayEqKj0MW41l4MImnX6O/CHkNl+3VYFg7aJhwANNbaEaO8jxweUYaSL0xmsx/I9U6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z//n464aQS0eFfPzVPUQujldQ9yWhZTbc9ze+p325WrrQoKslJp
	EdPkUGBx5aSQBKWTqjrUC4lNM7D4IyY1qlcGpbNx4YomYsHum/H8N3VxQBBDC0EJJ9Y=
X-Gm-Gg: AZFdTZcUAzyKeyC9j3Db75YcFalddPplkVro8K+sYiW/fLb7bAGXg2GhWkJZu+v2LN4
	YPviFmKIgTu1JmUZ7mU55ZPjF1Y08qIVdGuk0xYsRYXP6JxEtscUvPNL5jf/IdbhYtBM+HB2iFB
	nouv+CHzQBZi7XrQg5CKn8iu6tgLwPusQd19mMqQF5C+6R/viiPbJvVgxiqcLMH110KR+4ln7r8
	oYgiWYajAS3+xUOgR/QtEK3OJdS6w27/OoiP4ju5BvydAz7fomcmitf0k2tzDKPIc0fAJ5zSTe1
	8eiHLfSdgUVwhNF+iwdaNAdYhiGrux3P69nb0NMk/FV0KOZZVDS3ApJOc9fGa5QsGDQ1tvrJWyw
	YtNRA3yXWXtBwhKzo2GHvuINUGCg68KAkQii6caII9JBVrWdxwnG4l2dRDBrXWq1c2NOLA9U4ht
	PqcnOa96cok4j8ehRLmADy/VmaTDpuTad3qEmJAOopYveEQMB+GqC2g5biTE3B2G1Bs0HPn4H+v
	5f7Sz36VrcRr/3JeZ1Bcz+kl4m2kg6KgT/GsPOeB8CXNQBtcHJD6BKdSSBqjkfhMtKWGdaPMCVh
	iSGAK9NmoDC58c4l+A2nwOy0X0pdDtngupJKrkX4kxi1ZQyc588m64I2hs7i1OQEQkaLrDQwO3Z
	2NdSw8CoppeWjCKPQJetb/NXor9aH9B1L2I33OJkAPSY0IyoI
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr28510107eec.0.1796020988533;
        Sun, 29 Nov 2026 22:43:08 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:07 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 30 Nov 2026 06:42:47 +0000
Message-ID: <20261130064249.1874523-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
