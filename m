Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732493;
	b=bdG31LK1DrmY6BjVHXXZlyS2lqjKP86wRkfjrYNk+18sb71z1ofBFbAxtLglyj8PpE0H
	 qL6YB+wLKuOmH/L249VSG2OGknYTeOjQRy5c6QXM9ZMvVGMqiu3tcZmrDzofrTwJQmJUB
	 jGcjXc0x3zwi0weY3u1uzpcvxxEU7WmACmZxZrmqfTGzwKsHmGTt+4hpoXUp4MJKYX4WU
	 h8ULqJgRHiK3KXNhmMpi+bFa+mI6FtkzsZz+fvaTZv11uSO2a1uAkkS2Bh2OFnkcjVuo6
	 U5rGEhEL989bSnHi2GQdxVwR7Qt0GXMVgMK8tDX6/9HTAb1dz5gdnVBoqhlNeC68UZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Vj/XgKqSjMDcowP+8Hh2ZyHaFO+vjW7N7ZBtkJr+LwE=;
	b=FLlFDXu9M0wFxQ47cQbiE8uudtETIDibfnIZgZ7yZlaWs48KciwGPCxG4/ctChUW7C9k
	 Q1cdDkcIZsG5KspdvBkyP0Sawjkg17fSata8HJuBVah3BAuqyQMt0Y2WU4fazAslmMbt/
	 atcMyuKH9kd0JaQ2d5XSnzfuFwTygYaATeJOKQBeHqQO2SJ9iXjLTOQB6bqpBtQl4/KTO
	 nr67FZwshTH18b90b0+L9boqfKNyo3Bt6zGJ/7MRj8g6GtjVznLzNjyqC3RDRyPUaYr5f
	 4h4KQCFO9gPVlnS3FcHcY14AC8GiOYT/qq4PQLMgwGPWmLWiwSXI8K+REMGuptJc+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyLI05DE;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4281F606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4281F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyLI05DE
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0621eec70so35970185ad.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732492; x=1797337292; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vj/XgKqSjMDcowP+8Hh2ZyHaFO+vjW7N7ZBtkJr+LwE=;
        b=oyLI05DEh+Qt8DqXc0WAPzjzqzAEYUSwwpYess7XC6fch4oYIZizlmjKdakh6WavAV
         S5FuYf6zEHU7E7bWuZe/B8Fv6yoO0az6zAaCxORs1jahbSg2TjVexnAKQKTYRZ5z9/Fb
         dPr67IaKSY1F/2quJLbR3cu7Vu1TXLyiCI05ZC6dbX3wtVB4LQcTFv2whHkwFiA+5Elw
         ynI839SsvcQEdWapTDZMivc6E2hiwydqsU2Alyt8hR/uKE2eXp4Q5z4fbQKZrnQ1iLi2
         RS2fyH6sXMgaUPuGylrybCuog0fi2MYTyI9W7/KX1efIrPwlu7MB5wuMyG4BlylJkKsM
         ccbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732492; x=1797337292;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vj/XgKqSjMDcowP+8Hh2ZyHaFO+vjW7N7ZBtkJr+LwE=;
        b=XdFEyX6YywX9zmBNJdBW+tih/AxbMrR/yS4lNOpSbfmHIxvpkS5letVUD6KTuIqfEk
         Fr8BVpjm0TcdEVcCy1fVpKZD1fNCVBjTgT4Wt1M6Sqboi4yvoyAov2FR2tNynpaIU6Wg
         R8xNSlgkaEUc4ubci8hz9TsYtaBjbQekioprpVA9KEFQRAW4gK3KOl7HuvJkn/9mv3L5
         I7i2Y+jAxfO3nXU/r7oKSzvpwyPWhC18ssbXhx/b/20AEpJZDW9droSNdjAfGQJnapyf
         HqEfgYmk+8ffDAhs7LcZJFFLzpp/1CTRQ1+p/hYBNiV3yVWr8jGILkNp+hdf1kN2rSQ4
         K9lA==
X-Gm-Message-State: AB4q+uHK+EMge1bHSBzQsasSRyUohkQVLqcS2HJlLTPyjWOqavGrsmz8
	xzinLHYbs8OtGP5pxdL9LiJEXQDNM8CkE4t+z0JbFcvzTLFyGha3f+mMACIxlfSp9hQ=
X-Gm-Gg: AZFdTZe2/mGLZjq9BSjMHfDQ1reZoWbR8ishQ9zFoKfYuW5BEki/fOjZFuF7JnT467f
	QJqAWbqX8PqgdkjtjvD8sfGCPPS04NoTiTIyYqVYtyeAeG+VROIfnyXxiKlbLX5OXKsq80EW5Su
	LWLGesNHTYkdjg+5EkMspPv/dTeDfortwH+nuGg6qR8x3hZcAqLe0WcWWZNAaM/mSAaq6u729XF
	hDJdCjc96+jqR+gOfGYVxMyxhGUdKrEl2fCt5fNaqSdQ7m13fMQZFZIJR5uLcdGe38/CSUK/0Iy
	EFpoTBGEzVgeiIOh5evh5NhNAi6TnByNiVN73Gz6U7/2gPw1WHseFa4XhT0mrNsSWYVX6Wr4GUF
	ms2VIQKDYsR8bH91dEVNHMMzY+2RhqYyRcVUV5Mo1dbQ6t0ggSiS5NIfxNNteLXEC9yqV+B0d9p
	VpZ01eNuEFzip6WYaK9g1i5bjPUbQ04zQtnOoZr6sUJYueRVBBzSXABKl6e8KO47iEesIeE/Ff0
	+d36IBbQMje4IUfHvTCApqoJyUcPvv7dzdDQIudZ0GpTRFvsPwIW0aEyN/fWrcIHJT5Zlo6kkXl
	aL/w7APffnsfhKRBCx3aD4ykmDvUSMGJTZ4OEE6Li0vuQvHK9XDXuJnCba7W0uR/j7DAKRZ6/JO
	tWm6f1wo=
X-Received: by 2002:a17:902:cf0d:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f1ba13413emr135262375ad.21.1796732491946;
        Tue, 08 Dec 2026 04:21:31 -0800 (PST)
Received: from patch.eml (n11212090147.netvigator.com. [112.120.90.147])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm68207205ad.66.2026.12.08.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:21:30 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org, dev@openvswitch.org
Cc: Aaron Conole <aconole@redhat.com>, Eelco Chaudron <echaudro@redhat.com>,
 Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: [PATCH net] openvswitch: keep CT limit pointer type in teardown
Date: Tue, 08 Dec 2026 20:21:12 +0800
Message-ID: <20261208202112.54949-1-xuyuqiabc@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rcu_replace_pointer() derives the type of its temporary from the
replacement argument.  Passing NULL makes that void *, while the old
value is a struct ovs_ct_limit_info *, so sparse reports an
incompatible initializer.  Cast the typed NULL so the macro keeps the
pointer type.

Fixes: 403f96c32c9e ("openvswitch: Fix CT limit teardown use-after-free")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261206192628.ueMIjtzc-lkp@int=
el.com/
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 net/openvswitch/conntrack.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index d3326edcabf7..646d3c38a139 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -1633,7 +1633,8 @@ static int ovs_ct_limit_init(struct net *net, struct ov=
s_net *ovs_net)
=20
 static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
 {
-	return rcu_replace_pointer(ovs_net->ct_limit_info, NULL,
+	return rcu_replace_pointer(ovs_net->ct_limit_info,
+				   (struct ovs_ct_limit_info *)NULL,
 				   lockdep_ovsl_is_held());
 }
=20
--=20
2.56.1


