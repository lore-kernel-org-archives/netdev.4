Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609014;
	b=nqCYZKeErprOtno2LgYLELk8O39yKLUH942XiZtr8cdkeE0niaVDY72Z6ifjcGn2L06j
	 +CnxfOULXigD3zDwwGSAMCRy/sirf8Hz2c+Rk819UURftC3cVHg3Mb2+KQIKp9CYLplxc
	 8ppob8ljDfJhcWSabO/lqZQU2YXtZljWq1kb9hTAG8afUJH452aCCr13Imuw5pXW7b7C+
	 yG+F6yEeLcNUOUjqdgcrt9WzQSlAgGRRxQIqF88ecriVoDApn+TcdAHK5yJ8TN5BRK3oE
	 TbWgL6Y6pdGMRNBCypEhfI8QakYSRcy0qxnWMmtBH79n2WlI7tw6v66SOQLwoTMkVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:
	 X-Google-Original-Date:Message-ID:MIME-Version:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=PNmNdDTuP6xzx0zNMGlMJtOjYFHgs1QF/npW+ZUnZo4=;
	b=W9OR9jTaV2PJfoZkkOcUCliYt4bbDXMK1Byj8tl6iX6tPlxz18iQcpHNI9NguL8p38dX
	 OVSrKMd9PkFPMfSFdeYqVJ7ThEoCYu/McO3v0y/tfQia/Z4fZa2JvZaVx7LrjnyDSsuff
	 4EeW6h2p6vjDKCETYuQtEJBmf5emqpRfK776wCEWY7ZKDnf1uxYdVdccwuaVmRwjPn9VB
	 Afnu5hIYM6Hm21QJUhCkRc6fE+xRWrWVkMeK0zcR2nVXeYcbU61jcL7zio4bYiBRsez+p
	 GI4+GDhVznSYCk9C+TFWCdVMqyavva5JZi4AQ5v4W/2yCs1dSDUWYKHrqXl/5vSC/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHjKarPe;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B99F606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B99F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHjKarPe
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-38a4e434818so746375eec.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609013; x=1798213813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PNmNdDTuP6xzx0zNMGlMJtOjYFHgs1QF/npW+ZUnZo4=;
        b=mHjKarPesNgZ5oFjXDCX933HXXCmjQ2LBieP5iwRi/r5W0sEOyifS8XpTaJn0m9LyY
         Kt/18G7yurAw5yAJ58Du/Zd+qa7mWQc+mMfkt2xasyyoRAC5RRO8MFB6i/aaGTqrMjTS
         iXYI0SzgqnHAhS7jhLKqF737+YXUi3gnZ03uZbShCncwrLbuRy3Y9Z0Abx+0K0exjHY9
         jsRWF5tvDggQaaSEOs4OM4Kl8wFJEB+Vimk7A4VHtgUMcSp3PdWnuvCM4ErZmrcPq6hN
         KWpsCb8HyxCn2Q+lJzUDXpXVd4xFXi0Fze6ghH9CU3hi5qfqu7sv3KKwQxRrN+peVRgo
         ynvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609013; x=1798213813;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PNmNdDTuP6xzx0zNMGlMJtOjYFHgs1QF/npW+ZUnZo4=;
        b=hINGBP0PAIBsjMcqn17/huj9MZKx6uEHK28nAreGW5nIALGkpshnmXl5xdcmKhUC4C
         cWz+gTPEkwK6eEfVe4tYr4XC/BWDk/yuU7fiScuwesoa8KPULu5VvZQXcZ9rG6Y1+wYF
         YrA66QakW/j+UVI9lXau8UOUuGjbi8ucRalWgSsIRl+l+UF2CTM56ze/sLe0OWVvZBl+
         30lb5rH3MYMdwGyoYcoT4iUEfPZ7b8HPPmhLKek2FjqpUvrllh1l/N7rtijG7S1JgkHC
         mOjxFSVKYS7Xok7cmvlQtl0JiJxf5qpZBOWusYpOEtRhzV8olgPZWixEl+/rtFpXndW5
         zvqg==
X-Gm-Message-State: AB4q+uGmu/t+9AAhO7jjm1IEMMOaDABfIquj73NnSa0YVf9GCI0a90fI
	/OvK1qDyVgrjoN29mlyzTGiVifTAH/aff8kyMNQBWTvHaXJF+CnkW1OWHc/+iajQ3zNxYPcL
X-Gm-Gg: AZFdTZc28xLKi/8k1uW9qG6wv3Tzh7r90y3L5nFtltTktznJJ1pclIVcBftKPEKZmTX
	nhdEaYOXLgpXYX0UszGKqDxJRN9XubPd+j6fTUfICTDy3ZDpowXC/GgLvYD7kqUd7T9OE4fWrUu
	WM7r9QbYm8omwcXqmCuwjQyiFbfwPSRoe2BG5CovW9S69WyE9eDyn7ddDsSVu67AW1Q/Ef9sWm0
	8UpCD3ZMAjNFhuvyHEgfqDk4tvngxyZDc+M7T55s8d+/PObOLvKQ018OJ5JhELiW1auVUYLGzoe
	BzhqFfCkN8wSODX6ZOxQIBzlQ/7BTYfE3MU9MKmPwaDq1Mvy4ui9CvsUtjbA5AYrtHzlOPq+3WW
	VZyN3M/4u/M6LsIZ2mqFTF9YDxTjutFfUyW/xpWy8LE3NdCP63FSEpgOgu3uD0uXKRI/VhbdiZe
	Nddof599ZkxXYEN6Y7TgeWidc0mDLJrIcBkfitYvXZCKC6M1HWcq752iCAJuhcuzSB2M2vMrJAq
	vicGUQ3wMJ9jHrXFezxpG7sOoUwsrqCPvbF7C4DwmIgg/oOD2PuILSLj5ojTWOBd58dCZlQz55f
	sZs82X7atUbE5hiVhrzKws1+N8afnfBt17gaw/K7fIUj9w==
X-Received: by 2002:a05:693c:4502:10b0:38a:33af:4895 with SMTP id 5a478bee46e88-38a9225c241mr224307eec.13.1797609012705;
        Fri, 18 Dec 2026 07:50:12 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm28954289eec.2.2026.12.18.07.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:12 -0800 (PST)
Date: Fri, 18 Dec 2026 07:50:12 -0800 (PST)
X-Google-Original-Date: 18 Dec 2026 23:50:12 +0800
Message-ID: <1797609006134.2d25b849f1ae.0.n0ps1edzz@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Zhou Qiuyue" <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org,
 hangbin.liu@linux.dev, idosch@nvidia.com, kuba@kernel.org,
 kuniyu@google.com, kafai@fb.com, pabeni@redhat.com, horms@kernel.org,
 weiwan@google.com, willemb@google.com
Subject: [PATCH net v5 0/4] net: close dst device lifetime gaps during
 unregister
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

Route teardown can replace dst->dev and drop the old device refer=
ence while=0D=0Areaders still use it. Patch 1 waits once per comp=
leted unregister dependency=0D=0Agroup. Patches 2-4 protect three=
 reader paths.=0D=0A=0D=0ATest-only two-second delays reproduced =
all three use-after-free reports under=0D=0AKASAN before the corr=
esponding reader fix, but not after it. The delays are=0D=0Anot i=
ncluded.=0D=0A=0D=0AOn netdev/main commit 210f0db78707 ("net: mpl=
s: clear stale inner state on=0D=0Apop"), the series applied clea=
nly, passed git diff --check, strict=0D=0Acheckpatch, an x86_64 W=
=3D1 build, 50 four-device unregister batches with IPv4=0D=0Aand =
IPv6 traffic, and 50 stacked-device teardown cycles.=0D=0A=0D=0AD=
irect dst->dev readers in ip_setup_cork(), __ip_append_data(), an=
d=0D=0Araw_send_hdrinc() remain unchanged; their surrounding life=
time rules require=0D=0Aseparate analysis.=0D=0A=0D=0A---=0D=0Av4=
: https://lore.kernel.org/netdev/20261217174653.2155100-1-n0ps1ed=
zz@gmail.com/=0D=0A=0D=0AZhou Qiuyue (4):=0D=0A  net: core: wait =
for late dst device RCU readers=0D=0A  ipv4: route: protect confi=
rm_neigh device access=0D=0A  ipv6: route: protect confirm_neigh =
device access=0D=0A  ipv6: route: protect neighbour lookup device=
 access=0D=0A=0D=0A net/core/dev.c   | 21 +++++++++++++++++++--=0D=0A=
 net/ipv4/route.c | 12 +++++++++---=0D=0A net/ipv6/route.c | 23 +=
++++++++++++++++------=0D=0A 3 files changed, 45 insertions(+), 1=
1 deletions(-)=0D=0A=0D=0Abase-commit: 210f0db78707eca357ab77be47=
5bb32593532aa6=0D=0A=0D=0A

