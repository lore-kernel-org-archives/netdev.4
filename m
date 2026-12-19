Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679849;
	b=IRxZ9/VWIPhSAt7tSYLjl0nWxEVmC31pJe6bZ/VA9TFnILOVxVzUs7sEXr9okm0DvMef
	 dUC2FqPT7YpQfClTCScZwkoaPNud+jA9L7/P46dazOXND+I9YdHWjArPijACAlUVngmcP
	 4EOAubIn2hJalxGYohTazoX6snV92FdAoIyfFISZVClCHFWGq0e7fPbf0dlmNMC2TH59Y
	 5dKslVkvr88yLc9CyjVQDzLCDhVr0rg7hXe+z4OmZ0JGxB4v17qfETIR7Ub+YYxP1Y98K
	 Er9R5kOv9eMf5O/EvWRmU0I8XOpzS+8pLYCmqzcK/ixEpc51lii2xNf4JJIn3xHoB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
	b=GfMap8eIK2abF8n9pUTfeiueyzvufG5amQ7jg45Z9hZozXpSWviFpPkklxpSI/fYj97f
	 6m2vSL/nZobisz3K5cy7ykFJ+9NnyG95iOh9+ogsrha/hSftEE5tPTzJPpNTUNW8hCsRI
	 p4p5AGO9fWp5BA2CKGROmtJqnYtT9POvY6blOyFnrH9vxoCCWivCA1EVAJuj2rQpcKAtM
	 ku3uSqFJ1WBG4vkt5rlRgGlR+X3z4G8pTupvm6NZhazSX3lMS7frHW4YsfLwd1xr5SEWy
	 b6a7wztT5N+iR0+Ni1ANK4zdnCAziuGF0VLAc01aeXJuo2ev+BR0ZEIKxqZGbxPfU0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="x/jxODQq";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F95606A33E
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F95606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x/jxODQq
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559930c761so386418266b.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679848; x=1798284648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=x/jxODQqNRygU1fdtZWZhjqmoYeJzFZm5qYKDyhGVUcJOMsb6E++Ok5a8Y0UvvBA0a
         L2BWwME/onMNJYqX9qkO65ovSFNngyW8Lvdyjw3xiyIKD9oc3i1A6A7cPAh0ekTS0hxA
         kV2AkrYPhHn3b6JAmZbd4NoYL8e2XdaMUlnzNjgoVsh1R6EZhxjY/k0IXv2sUcNpJPww
         LVWNye0EgIuZk83yr11b1y6mWUHjL9V4szrFEGo9aotly9vaSFFtFV4jld/3U9Excv4c
         7qfsYEPXAK/3+hKN0xqz0JH+/TOatS9FIowcMnt5tB0u/9xDLhsSW1vNaQwIrIIbz0Z8
         2a3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679848; x=1798284648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=gu4j4o4mfaVWVfvo8IsHHhGhYfFOTG/GBcRoA31gnfKiV80JC515tA9y1oCvHJSsU3
         7jCT7GOi+d+sxEiT8v/bb5GnS3fRWj9WWJJhOfUZ7/Urr3fQ53LBtNFMI6ju7yna9Aim
         wxA0NP3CMOM/VCh9gfPsMDG94RsZYjlTIe24y57EqsWcKhfcxgNsjADJnzA1YqHWnjJ8
         5niBT0f68WUIV8B2w7oz/jNC6vzhKaowbKlM6zB+a/pcM8XiC+K/z/itsl2rgocY25dY
         X2OK/DDbNBKGD7CbF7m96/SZbYFME+x9L3seADQG4x5B8By9njhH9MdeLrtAmQkNq07k
         m/yA==
X-Forwarded-Encrypted: i=1; AL+hErGN9ldnFsjOpEY67yJ0x2zRMo/hJ7FdxmPUUH1cj3aCFOjxw4MbUCNBt6hSebR0zEwB/UtlzuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQeyslnIAiaHqZvb5NpcjN8ZTteGeU03jU3S14z5PCfiwimbij
	o2Hws6/jRvfBXf3bcnx0ynAQNJ7dRsZqj3tp0lKoZ2TW8Yd8yAZExz+RAajoLli+Bg==
X-Gm-Gg: AZFdTZfoqn81rAHWBjlbSUQt9z8mnXUjq1p6orKrR8Vx2sCF3HG8A+mMtQAJpsxpISb
	WbWnbyzO7hW99nU+kRoKWhr8WV6T30IzRN+4HuOph4AaCWa3t4h+YTgbnQyEqsph6vqqA62b4ST
	genJuFRI1HmdsdJkIgYARCdZQAkwFtcTmLdsFiLAixlv3rSGFjlzHHAbtTrFstV0oM1qNiPLpEX
	8SsS4Jk7Y0lRxgaSxlFVizOVepmszMx57QMEvHX2WUu4Hk9464FqOKWAKkmzH5mzhUlzhDneh8y
	+4FQcY9CarmhSAl/yB2smVLx6v3WzX61JU3qyw4UGIsZk2iYGdYezWXUF/vPnQt4sf+bLEW2lTD
	pKegArplvVvDs9eBfWF32dugy1jfvgryfr/B4pWeF57x/RpXvwnRg+xOmAHi5f2Yxjl1DcJcDW7
	FSKMX+7iDQUXlECPOMq9MhdDUOI5zinuEynlxPqo0Y1g63BIA6RCaL6ieOZTuOW12wyJekmJiyl
	1mF4c/bu6t9glql5lKyLCrgbzEePa6oHkKGh2ZutFHpF2RINCv3A3BWfGZpxf3+IWxari1zzBuG
	//gYmblN8qhwAaEaD9ausgulUOVPCx2Gcb2j/Kq+KqkXL/ShHFsPldRcHRUHY388+ds/VsxY8J2
	/+h9n+JPUUBIo4fHtcie4gjZr67eJ30g7ohg0P8oVXPWcQjlms7HB4Y1RsT4W5+WVbVxUs1X+/v
	IBGxiO7I9Smi3v5D5Y34GtRnlPefXpsLvVD52CCv06MP8gifymDA0F1xvFoN+wjQzgK1CY40QTt
	K3e0KsfqLIfLEHo1aAzsYgemL7stcsq+W4WChobrLfvyOYuRMPWGhheC06w4MKUlgRmzFEGPiFo
	zbdZTEhGP+6Ky0VUamfjOvTRUq1LLaUBuZgueydxRv4vn1vYpF4L8pQ=
X-Received: by 2002:a17:907:86a0:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c599c693a9emr62829566b.22.1797679847953;
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Sat, 19 Dec 2026 12:30:40 +0100
Message-ID: <20261219113041.2591059-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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
In both the frames from the port carry what the flow expects; the second
is the case where the last VLAN of the flow is the bridge VLAN. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN. When that is not the bridge PVID,
the forward path still looks the host up in the bridge PVID, so the flow
exists only when the bridge knows the host there, from a static entry or
from tagged frames.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 699cfa3441cc3..82ba8f0bdd5cb 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -120,6 +120,33 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port keeps the vlan of a vlan device on the bridge, which it sends
+ * tagged, or the bridge pvid, which it sends untagged. In the second case it
+ * takes an untagged frame into its own pvid, and the frame reaches the bridge
+ * untagged, as the flow expects, only if the bridge has that vlan untagged.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     const struct nft_forward_info *info,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	u16 pvid;
+
+	if (info->num_encaps &&
+	    info->encap[info->num_encaps - 1].id == path->bridge.vlan_id &&
+	    info->encap[info->num_encaps - 1].proto == path->bridge.vlan_proto)
+		return true;
+
+	if (i + 1 >= stack->num_paths ||
+	    br_vlan_get_pvid_rcu(stack->path[i + 1].dev, &pvid) ||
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
@@ -196,6 +223,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, info, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

