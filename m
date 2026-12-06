Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598323;
	b=1L1peERwebG72Xak3xZJxya+qqxzyYpVI4Frgf8rWEyLkT6gi5hauaKlwGafJ0eBav3G
	 /qRp7u/N3zMLV45W8F8pfO2rM/7y2+xbyY2Tebu1vzGen/MBlwlkNJg7gAlE7mXjPLcy2
	 ItI5RrXFf8lv0FyzaBLzb+TMKyPa2KgiP/pga7EWffxOS0L74OSWMvRH+RBezXLfC+4BM
	 RJMatgVUdQC1GBWVe/3yaDUXkr+0DRbga1dpzICpsivoBjYoMdMYHmAiZWjF2okyHpWy9
	 rkiaNzlvkp+gwLdoUC+EVDjvRk/GLQ+HQN5xtBrKtPWy82EU4nD0F2HY64IGVZpZ+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
	b=4nEvXvmez0ChHljKYnDyBsPO6fUReW8DjUqMce/GMwKSTHmmNKyIk8a501n1Q11ZXy5V
	 xX1HLtdI+gsWTPDSTqcmFBWkR4VeWkTeQ46vIBbN7RFmcMSDgadassLJEUX8Iad85LcKG
	 pq6mq27fjIhSJp5hoJyz3ZowdPaIMYX8VVqPbuV6kd4gAztfBn7rAry8+j1hcYy/sKGht
	 WSSMWTs37MQckPzF3hwuMprj3kMa8XKzg9eICCM24R8FOlIZY9vMcCet+zT5x5/her1KK
	 3YfUudKtJ4kU9Y5So6tgRCSbG8J6vlOhrFcVnZ4LVoRgrSx/w+PD8otnMc4msYiZ1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00D660A380B
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00D660A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c554097da5fso173916266b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598321; x=1797203121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=HiSOSr+apCdv5DrHTLR4YJ4/x66LH9GAs5aOHtEjG632qV9XhYAWTwsGY4gcLbOng2
         /eD2LXPXEL/h3ZsFDYMR3mfuurUuQNRhgeqLYFM9RcV3VJEXgqBiwHd+C+vjDmmsFMY7
         eoSn+9ovr0y+MwNWgrWAFFRvQnMKeyTakud8ut0LATHSjbAB3UI1dsYPHzW10yqPLf55
         VWgVx/e6M1akjEpTCYzC4dXchePR8a9aFlDP9NvjCTNkPJvQNFZIhVRdysdfSSrsWafn
         PUVB4JD1RPP/Ek+jtdkzETNcH0MAJ35/ONGHsMc2kuw1ZnYdRM23pGgqYBWppE7sq9xl
         Hwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598321; x=1797203121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=zVMgYujXkWLKjFHzw3jNiDoCJMhHykVqO2W9dWv0MrXXBi2DOIupBAMJ+R85/eMnSQ
         1OTuMBl8J0kFEfzssygA94ImMzcI+99jTpWsx5nEUU9zINqeg33G/wf6jzO3Ep1HAu8T
         bKgQYU6WdD9tRPwU59L0vE8cjZmsufJSQpbntWjVY0BtCq1Vwub5C15cvQ9fJdMVffb5
         M0NXkrJ4ob00b2+7mSDcR0WUIKZU8KqvnVxHtLM8niguzcgJCIzkftbK05Gls9L9kn/7
         rDv2BZSV8YLLXivyGN0VuoJDf4IT08OV+9eXiz8PrLHRXBXVOWaAxyHNzPp4PQBLtTdb
         6PLg==
X-Forwarded-Encrypted: i=1; AL+hErE1rGuUl2vBjaeUnSFKXpreQX+FzaqAzZ0CWDMVtfUFaBqrMrEYpsfjjmc+uvF7jiMNQHsd1os=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bMDEvoC+zZe2I4hwUlv/1/VQ695HR754X46jOrwwe+AxwpH14
	Gqxo66cFKJI5rnmsdsQbJEsuwv3WICeQL8+0o4DPQvweMxWJ8jFxnEfzP9Phcou+jw==
X-Gm-Gg: AZFdTZf8/YddeNdVi1bZ8YwLsAzjRPJzVI+hHtXe1X+Ej8Sw6EirQb22jK5c3GHBHtd
	S+GDABFHH+cEp90X32qikxdTpQQvATS47OUN8t8k/OKUIKycJyq+jFDZ4JIXbg7fKyRx2G/XuJm
	05t5tOy8YX/s6hhvCqPmESN3dGqegLGFulL7beBCOytlnnKByjPe6HoFPU3gOboYOFxOhC2bLp8
	VyeEYDuttHkS0TdrSQO2ziOBpOpMS4NoJC0LHA/QZeiKYVAJlCXz0YuJZ5MgWQr95ljaEV0cEhD
	Tz2mw5p972EBNENp7cu8LqiwLbCPH3lwUUJZufZem9YzyNzx3EeDWtTeFtrniOPM4ucEaO+2QoN
	G6LQxcc8e/66xW4qQ3DI5PzSrjxxNU4Nmgxvaj2DZg1VIlV1qinbN1PQqN7c8Fg0dGMeh3B4taW
	5KtCsmVtTfqjRAdi/3flCmaP2IPg8fVNKWocNbVqmtTtI8NMZl6jibxJSF9LxN62r45RHUVr3Ue
	VmK2aQZR6PNZRgsm8JeSpbQqZ7dYFIzk13sDAtl+9Iv+D96+vf/Rj20b/4pA5cFxWZypaGGE2MX
	+9HUz9oYijlOw0QCWPPRR9SdRGY7jxGVlJeHYBqcuGZ3BDsTfoJ05EohIsQsGkNbX9FWLRoMKvN
	YL4nZ7XYjJGZl767iepKNeHgsZAWLAspk+3P7nBRNCi+7B+5yxzwaxsRc+XF209GXwGxYeBf2ir
	s6uSSQQ949/6K/LgZMwE0X9kSqHUhUHZMjuQyK5k+WRq+1M/FpVf2pdOZXh9McsQzhRi1+Zgojs
	VqUGJ9qCcSkiDrM+8cqShsoWGXuezQhB0GXV9nLcbvwuRdEWp3yA/pUanVBjCbaKN/64sVQbrOS
	3xuLXvvmarYp1tWdJvJ28xaPiL+yaK33MRyb76h0be0=
X-Received: by 2002:a17:907:2d0f:b0:c55:46d2:acfb with SMTP id a640c23a62f3a-c5546d2aeadmr194411466b.37.1796598321568;
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Mon,  7 Dec 2026 00:05:15 +0100
Message-ID: <20261206230517.631458-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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

With the address on a vlan filtering bridge itself, the forward path
takes the bridge PVID and reports a port that sends that VLAN untagged
as DEV_PATH_BR_VLAN_KEEP: the flow carries no VLAN. An untagged frame
from the port belongs to the PVID of the port in the bridge, and it
reaches the bridge device untagged only if the bridge has that VLAN
untagged as well. If it does not, the frame still matches the flow and
is routed with the flow's route and NAT, out of the VLAN it came from.

KEEP is also what a bridge without VLAN filtering reports, and what a
port reports that sends the VLAN of a VLAN device on the bridge tagged.
In both the frames from the port carry what the flow expects. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index cf33fa2a6012c..c9063054b3b86 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -121,6 +121,35 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port that sends the bridge vlan untagged takes an untagged frame into
+ * its pvid. The frame reaches the bridge untagged, as the flow expects, only
+ * if the bridge itself has that pvid untagged as well.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	const struct net_device *port;
+	u16 pvid;
+
+	if (i + 1 >= stack->num_paths)
+		return false;
+
+	port = stack->path[i + 1].dev;
+	if (br_vlan_get_info_rcu(port, path->bridge.vlan_id, &vinfo))
+		return false;
+	if (!(vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED))
+		return true;
+
+	if (br_vlan_get_pvid_rcu(port, &pvid) ||
+	    br_vlan_get_info_rcu(path->dev, pvid, &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_BRENTRY) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -197,6 +226,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

