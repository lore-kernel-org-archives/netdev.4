Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832816;
	b=3te7EJQdLDUl2nvfTajL8JadrySihELGQhHKtPEnWjqYRqzyPhtZgdyh5ep8iCtXtWXx
	 9QxYvYt8y2VGR935inak91DuMVhDklJhZ+Mzn34FzWyIm6kXsCBnC58geD6yDNqflYNiG
	 VKjct7Hxxi/5jwO6Y8F/oh67LcKLxAMlvRGfChcAT+1QTi8W21w+hIP3eqHhnJtqg6EEd
	 rN5wpt5OEXrLLHjfLnEdFDhOZO6JiJdf0e8zV5mGl5BxrhOwo7hEW21733gNVNpe6PaOh
	 aI6yo9re7fay9k6DolThkS8W978i6zK3NMNiWlg5jqpzHz6zFT0U8m9AxnCik67jFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
	b=cQ2X4qzS7JqGz/zmUhA0endDYj+6hU0Ie/7E5EeTXzpR0irHJOJHooFwzQ6w3e7vmT9X
	 U9G47yRtq4PQ59S2M/JDpSsGQiDHDo/uncpFzlBD4FCUQomR7qJiarM400gnenoX/7LnP
	 Q210jPy9f58yDNUkMTj84R6VjDZlgMQIremhewwSl7kAXc31UnldWEFxmVmtpdWGqgLpd
	 JRwaA/vK16AYjHCzNKgTFXSwO773cBnpu5q9hSazxt/dvAt58tfvpcmgaHr8aznIwnxkK
	 uqFTQ7CUyq0eqWr6t9v3srLfWCvUpRES7toZ98mV6zVm40mLWF/Auh3AX/bw6XpUGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D243C606A68A
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D243C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5aefeaecbso6433263e87.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832814; x=1799437614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=zd4yw+btshAJnEMglMDUfnq0BnY8OMUlKfK2fB79lB5Xf7X7hh722+06NpnN/3ngdJ
         ZILllXDkG7Go+F/RZplTGny0/UuEEoLgY0EvR3L80OR8s6XxgBj+9iwjfeRSCUrNhbh3
         UNhBG0pq0YsTmRYuDBrfdLoQx1f6yijAQ6vT8thjOmmm3braE/fUehE+LtMrs8wQiJoa
         AvnAQSJp3vjofZ3i/53jB/Wr7sw5ydKax0Unm2Ph07/d1WG90UCU3d6W5RLKwzbjyuF3
         yMfp+HRrPbTTceKjZtGD0gTv1jIyBTiSoRLeF7Ei4rZqo4asCjU9cwtS0869DsufEUYE
         OPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832814; x=1799437614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=j2I07ucp5wfgeh0c0BQN/ipH//9JEFB3vvhpvRYbOqHsa98udKOEugengYkm20IL0D
         3kbGBVucAsyUAuFnzABlOY19u5CXDrHAD2Qf/6kaZiOOUCVONSSM36ua2x+Gf5KrT8HC
         ImvJwxTy5odUKuHOa9yoFi9YcIMUe511GU4KEDw6UzC1TfD0AURptFodAdzLMmw5jlUO
         G+U46cdBmeVMvzDCYo/R0fZFhOkav9TenNrDbFgl+SaNzjgw/ju8WEqPt9MXP25QP4Xd
         Hzv+IHzXLZdLK+IXUDYeKGt1p8wtgCY+15enxia2GSAogZV74OwLX1VDtoK53+XU4A2t
         Jsog==
X-Gm-Message-State: AB4q+uEnG/sHRkO5/DNr9y25BKxe9UA0abCL3R+1/q/Q87XRK2GBe9CP
	LUwyccHFE3lkhuLml/XDAe/UQ4JwgNr8PZTG+EBMVauTDA4IssXtUZ/0komqjMOH
X-Gm-Gg: AZFdTZegPTMpta3o1cMFzl0o2mfwv0H5+E2aO+uiI5Tg4cWKCBDd+Dag1/24gNPf+ZU
	q9BE1DoV983gxCNnrVb6QMv2zUi+ndVTGDZr3+4G24gkvl5zmOIe0LsSPykNO6y7VZttoqjiuPf
	0/XQCik2JIIZNhF2qi0bH1ICNskHt4P/G+ufUU6qxTIv0IFba4xcICKEfRNFdkcSpTyc9PxlzeA
	UX84WE1bLG4w8j0gfFyuELbfTDiCJkRE+la0VY4dkIp0laViaF2EmOk7LvmLZWmGJxl9bgEqVh0
	42XdOUevUlhyusXEiK53uJbyIkcSg2HdENwkz2DsB9budMSciXbipvecASG4yerttGTa9339jXf
	FklFVPYDqeYdrBOx3O/61wRz9/679njSe7+Q0/ZgJ2QLPbV49mFMSV/6/ohDGsZmOITDdHLbqy8
	1AkLKhkmCcq1UhiSZNS9rTAz0bBkATsyM/PCNHpEjgbGFzuVr4nB+wOCaOJpjDFCygIFtiLl+MN
	t87Vhgjui//VqShkAPZrfjJfp8pPbOPra5pj9wwD2/ouo4J82KaPye6KgQ6La7uTsHAnqJSlRCc
	pHREW8/0b+Rzk5duJ/B7lyOIN4GbEIOhJDLKkDzHUvOhLcaxPU3KgkxGBSI+xSu7+/PbTwrOb+4
	jh3aLCagfM2HdQ3i5639JWK0kBv0R5/TMSsDgFwbdx3OmrFjKbKfXXtwpIMa7US5mTes=
X-Received: by 2002:a05:6512:61ac:b0:5c3:1d67:4091 with SMTP id 2adb3069b0e04-5c5a3d075f0mr7309607e87.29.1798832813670;
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 2/8] net: add NETDEV_XSK_POOL_DISABLE notification
Date: Fri,  1 Jan 2027 21:45:32 +0200
Message-ID: <20270101194538.934666-3-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Consumers of driver's (tun in this case) XSK descriptors (vhost for
example) can retain references to them outside of the driver's own
queues. These references need to be removed before the pool itself
can be removed.

Add a NETDEV_XSK_POOL_DISABLE notification that will notify consumers
that pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 include/linux/netdevice.h | 1 +
 net/core/dev.c            | 2 +-
 net/core/lock_debug.c     | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa82033..7db4be61e3d3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3303,6 +3303,7 @@ enum netdev_cmd {
 	NETDEV_OFFLOAD_XSTATS_REPORT_USED,
 	NETDEV_OFFLOAD_XSTATS_REPORT_DELTA,
 	NETDEV_XDP_FEAT_CHANGE,
+	NETDEV_XSK_POOL_DISABLE,
 };
 const char *netdev_cmd_to_name(enum netdev_cmd cmd);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..cde80cda62d2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1938,7 +1938,7 @@ const char *netdev_cmd_to_name(enum netdev_cmd cmd)
 	N(SVLAN_FILTER_PUSH_INFO) N(SVLAN_FILTER_DROP_INFO)
 	N(PRE_CHANGEADDR) N(OFFLOAD_XSTATS_ENABLE) N(OFFLOAD_XSTATS_DISABLE)
 	N(OFFLOAD_XSTATS_REPORT_USED) N(OFFLOAD_XSTATS_REPORT_DELTA)
-	N(XDP_FEAT_CHANGE)
+	N(XDP_FEAT_CHANGE) N(XSK_POOL_DISABLE)
 	}
 #undef N
 	return "UNKNOWN_NETDEV_EVENT";
diff --git a/net/core/lock_debug.c b/net/core/lock_debug.c
index abc4c00728b1..eff647e23904 100644
--- a/net/core/lock_debug.c
+++ b/net/core/lock_debug.c
@@ -61,6 +61,7 @@ int netdev_debug_event(struct notifier_block *nb, unsigned long event,
 	case NETDEV_OFFLOAD_XSTATS_DISABLE:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_USED:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_DELTA:
+	case NETDEV_XSK_POOL_DISABLE:
 		ASSERT_RTNL();
 		break;
 
-- 
2.43.0

