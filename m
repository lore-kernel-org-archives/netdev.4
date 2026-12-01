Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109159;
	b=oPpw2MWN1qQc6+jmatPvJxMGyIFgxr5X4v7ThxpbIWr36mC0WXz2jMpfnd2AXZnbfcr2
	 EM2+GvwljT1KrEK5CVDLfpmi216jkIH6ygI8+1Rev1IkFqS5OgLXq6LEdjHaZugARbKR+
	 MobSSU9CE/sst6heercnw+4a1vx0lUM2kRddjB8TYGHnB6RBq96HJKP84ZMiC7Nh7ZCR5
	 +ux9Wn04mjE+gZRthxAhEjfAREqc5gum/o4Wj/8mhrioR+Lyv4LG+i45K+p3FmlDQGIgB
	 2AtiG4o80sHCu4a1ieoNFxEC9cu+mXd7HWlYE9pvOUq1tqQBJZJ/D0smqxb3GBFvcdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
	b=coe8DNyYS4z/aulOcX9Bvoja6uzUWyT91MuENrLWeSXF8foRw/myUJ8k8L60A3imhBJh
	 EXxTHk1QwBqX83dA/DvpUry28sT1SMp+Ge9ENesjKYpEtCZ62r4HhU4zV6ZBTzYrAsZXc
	 nxuFOWmlN8euZXta6bicIdcqjSY3Ddd4k2NS5UWewKkdtP5zqiAUO5zj+2rghX7ax9RVP
	 eqDuxRuIpdoOeWURQZ2YBIZ6uay/3KaBocyq0ywZ/CE3l/wRRPINQVXi4z+5EjQgl7fgz
	 rDiOgDox+lnOIxVvoYrPC9iF+86o+QinBefYYwtmhHp8slb8hJtRbparHq2rXx4HfOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FO/A2iO/";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C1F606A692
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C1F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO/A2iO/
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so1786730a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109155; x=1796713955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=FO/A2iO/c10JUdFZU18aR3PAnQhmaWFIRWT2+XLQdmtZdr0qpyAPeJUoQqmvIb37Ha
         G3OWZo7iJmpLF4ZrSLBDAN3RQWONB8KpMhl07rk7jOnhjNRh36paNNn1y3RDnVXIN7K6
         UxVa7DlAH9h/SgrhBCNkM4sFNJQRbzU26+KAgL8yCadA3019/E+HHkElBYXzGrLKcwyy
         iujt13qTDILZyOCkYzi2brPWIcVVcMNBi6mvMVSHnGnDpk9R+M8vy0UsARKL5Uj0XUg2
         nKi5+YADHceHV/cKf+fpVCG40zSowfmrcZUjF8fD4tDysdtWkfKFKfDNh7J+pSSQhP1o
         6Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109155; x=1796713955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=vjDVwVNf9Lky26ECpO4KellSOamo8vKD5Efs/8NWlV0GV1EQoChGG0JyDx5ZpQLC3u
         p8ArqL9hrFgiTLDrGWKZWhx5LMMPyCPyvdOoUBIvGJqA1vWyd8RMzZUL2iTW9uq73Rs8
         u9x4GJ5TPtOAqG4K09n2q3vl3D68XHtCFQbioO0QOtzfYMUWTv8De3g2nTL4mIeQbYE8
         saPEEcdvphNAhRtM/6/S4kx/lNFwN08WeVl+519NCIm0vmiqmKFGxHvbZVXlGdicSXml
         TPd20xLuHPCO/fY8AUzJw4iq7lR19+u8ioCy6i+DT8EM2kdyYiNjPJPYWti8jwoj7AQO
         8FBg==
X-Forwarded-Encrypted: i=1; AL+hErGV9SYlA2VdhkffhKR83A5ZQON7M92XiQv25H9xK58XAaPpcC9Dfr1XuYSHiRV+Nxk/d8WrHaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GYB7dCkMDl1VRpEVENyexPQEzHpANUw9AiUrvOW0b5j4c87AI
	sd5mpV28iuOl8ZwsmEF+XYrg3WKl70z17KjaGG3a3iKiPR9vXbR8vleh
X-Gm-Gg: AZFdTZfUmt0t0C+4VPzN6a1F9oCIyyIT40Q7YdbwhcTI5FAJmlOKf8FR8IXExGZVY8I
	pZn9FxSdkx03cK7OeAt8uiewWjXxuZDLgsvajxx84JzP4qg1WXd37kJZmYgrhizVzcrrWGn1jLa
	76Kh62AQCpQ6wqzalIAVNYOo6H1xdszVI5kwqGAd2UIVEDVHqZE1LL8C/g0owXR+91vt5wooro1
	/8Owu4Z/sXlAATF/wOQLogdnTNFpT33m69aLFpWfc/5RMo1+WNnm1IlrC5rQVzGt5WZazvT3yUN
	/lXAQ6LTy9CZu8dTfndCTIPPq8oxtbyyXhfjK49FoNA/8L3aM7wIKM4dGj0IAIzbSbQFFLuf65B
	AcWEmQlIsZG2zudHRaq7kUOiY4g1JYS1GBm4AoLC5U6qOBa4NGYdz7vOJ4BiBmtvirOBZoPMr3l
	qOqV+gBaCWoVqoysTsEJuJ5YHJgiDB4eYLkiZg2cjn7l5K381FAYguw8yWGJ+Ip9iT7SgOhHrAx
	bGv9+FaBidi6XRkmcCvsD0CPzSEj0+ZNBcWkC3bBtjqPgWkG+JLpmDq5LhIU4kugvt5aPM2UOwV
	d4qSi6qOltfLZ5VCEHzsQFXh9L33SB/7zASYdWstd2u6TkBSQUm483c8EggXCyVX0+AJngnxbA=
	=
X-Received: by 2002:a17:907:e83:b0:c50:a6c8:2606 with SMTP id a640c23a62f3a-c513a1cf79fmr2696618466b.0.1796109154872;
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 2/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:06 +0100
Message-ID: <20261201071206.7311-3-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

chk_channels() reports mismatches with a "fail" line but never sets
ret, so the script exits 0 even when channel counts are wrong. Every
other check helper in the file (__chk_flag, chk_xdp_feature, chk_gro)
sets ret=1 on failure, and all chk_channels() call sites expect the
check to pass. Set ret=1 on mismatch.

Three more checks in veth.sh print "fail - set operation successful
?!?" without setting ret: "bad setting: XDP with RX nr less than TX",
"bad setting: reducing RX nr below peer TX with XDP set", and "bad
setting: increasing peer TX nr above RX with XDP set". A kernel that
wrongly accepts any of these invalid operations would be reported yet
the script would still exit 0. Wrap each fail branch so it sets ret=1.

Reported-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://lore.kernel.org/all/CAG4wq-cd01i7YrcFPmma=BXUcwn_PK=wneKW=vyEBYzQ3Bn7QA@mail.gmail.com/
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index bd0d19c49b7cd..a7aa1a677916a 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -192,6 +192,7 @@ chk_channels() {
 		echo " ok "
 	else
 		echo " fail rx:$rx:$cur_rx tx:$tx:$cur_tx combined:n/a:$cur_combined"
+		ret=1
 	fi
 }
 
@@ -579,9 +580,13 @@ if [ $CPUS -gt 1 ]; then
 	ip netns exec $NS_DST ethtool -L veth$DST rx 1 tx 2 2>/dev/null
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 1 tx 2 2>/dev/null
 	printf "%-60s" "bad setting: XDP with RX nr less than TX"
-	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
-		section xdp 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
+		section xdp 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 
 	# the following tests will run with multiple channels active
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 2
@@ -589,16 +594,24 @@ if [ $CPUS -gt 1 ]; then
 	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
 		section xdp 2>/dev/null
 	printf "%-60s" "bad setting: reducing RX nr below peer TX with XDP set"
-	ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	CUR_RX=2
 	CUR_TX=2
 fi
 
 if [ $CPUS -gt 2 ]; then
 	printf "%-60s" "bad setting: increasing peer TX nr above RX with XDP set"
-	ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	chk_channels "setting invalid channels nr" $DST 2 2
 fi
 
-- 
2.43.0

