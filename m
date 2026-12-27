Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343243;
	b=qKdnpuCsrkvWFhMHAIc1EmuNLYVPYBwUzYIYGS7Z2Wh5gjbZG3o2mA/mmM4TrIW8TD6q
	 b0YFOIHG1uStGOQTsQVcymwy7qBLiFqa/xs9A22wrcI0d/4ZrCbojMoTva8FyeTEJ/UEp
	 iL/rdmaxEQ30DWMaBj0X0AGOg2ut6ZlUmBrLn0i+3fVI0JKXuy97VmQwfsy04z8FmV4RI
	 LWdTdNgLDXbVikI0bdg3Gl3lApipUjlTJwwBZTAvf4qjIf2qg8Dq7XKST5GYGVeY1frOj
	 Tui0B8jPT79yRvnnYHTJERJiiukY+GX9RjyXd5Q0UBQpSLPteCaaMd4ohZ0AxXHSdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AjtAMxe4qLLwZr/NnLOI2IsZWdtDL/+yYFqEyOGEByM=;
	b=oIC3ADo6fu0Nn/tQ/rg5s4OQVGCmgfUGaQ+/0XOaFEUXMAMDzdC0BW1oTjirA3CcLUMk
	 rc26SUtzThoaY8cirVADUrhKMzwSZMVrZibGbLpThxuxOgBogHwjKP8jrNWYThHHTCc5/
	 5OCkmX+B3XCBJM2HnD1dQeh2aRNX/IwDYXOhxsA4bBNS0TJi/iK+Qle5NylW6F1oFZlVK
	 IH5S/rw93uuj3W4LPEkXzzgxqY8wa7moUI2d/WGrgqoXUE9euSfPVWQUHnd0SIx7DA4b4
	 qVovgSE8EFAnWhT1jWF3LKd8/x5GbdGC5LLF90P5JtGquHSfeRxfdsxPWvVANI2nLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcRYAMVJ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CDB606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcRYAMVJ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b978so2301994c88.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343242; x=1798948042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AjtAMxe4qLLwZr/NnLOI2IsZWdtDL/+yYFqEyOGEByM=;
        b=jcRYAMVJvkI8wjNxts0tW8H51nAPKHLgVTTM3GTWx+/z3Pa1HkNUOUalmQh8zckPPp
         9uUkWE9nPlpaOGVnM/U72aHr0lQNylq7jctwGslsYh/UnIBIvdz+prDdpPwGFUsTwkEX
         Pjn6eO9insXevco+pvTKi54Q/QJj3VUONWSkjMitk17gNDs7WGhv3PrdJtgA/Mx2+ZGy
         FyXFiWNLfTquW4pbhJTMlWV61IR46h9/3dDtRMsrxgkZdu4CLRltAwX5QBJzx+Zf6HIR
         7QO1eO/09Vsl13Znnt/MWUJLkgF0lpd+U785dNWF5mZxLPjXijkOkL0vaZzJHFUZbC6n
         YgVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343242; x=1798948042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjtAMxe4qLLwZr/NnLOI2IsZWdtDL/+yYFqEyOGEByM=;
        b=RIhqAxBwaAAS9eUq/Jq5DxxL+riv47aZLUVNnnI18B6GX3MNk26cLdCXZIKs5cE+rc
         ej60EDeQoC/O5389K+AZBdo49Nz9GfiUTFNF+Cgg3Rj0XNroYtJith4of4hQIQYKGJSV
         WdA2o4lTLohKDg0Q1alWOLAU7/iPGVxqRcgxEIi4shfFacDlt9tLF0p/s6bFHEpiHTEd
         NrwyzClu8Wb5Eq4zic21kLkn0Px0rIUQOHQe1dNWNv/dZ8nP3TJlZUm22lNjiNEXDJSZ
         EaG6mqWEbICQf8+d7Uj181vLama4CpqCpZ/wRxCUH9wX5A/WVXKKAYp3FtqBz4pHi0vv
         Hrug==
X-Forwarded-Encrypted: i=1; AL+hErGsZLumIjgex4RQHSYV4mx2XUKmqEKDL/m5OwSrhKyhvpohyfoSZB60JUUoBgS0fRHoeV7qo5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPL6X+eRNqNdRRlbQsKKsg5LJckzIdwOW0T10iSbUf2lm6hyYb
	zl3zRdETmYLXxVAAQlYWI3AR8+LLcJhqOwd2jzOBaQ57XR2QoweMbtX5
X-Gm-Gg: AZFdTZfyO6Tskr3hWevr3pk6B2NJWxx/vB4ASTC47XmeNH39dn3LfamCcKXyUmO41oD
	tMkfjUTf600ggRzLFPJllFQJ/etlrdP2CT8cG8dXr0wYKZVlBDlR1omM66lb3DHNK6U+zpnGA4y
	vCb8wgWSD7kZ+eAWWigu6MdjF4J7jqCsZryzONP384cQztzMKzVK06YLAFUtXoHNqqSs3lfm8DZ
	ECRSpC2buUsGH5M5A7TH5cGy4PK/s6lCYQokMDgnI+m4AYLks8XCXPFDXxal5IdDVDJSRdKsMgC
	i5tlVdBn819wg+IqV/XbxUbSuVj45ReVDZ2TExynCsGyb4N6MMMWTgySzbF4TKL3kXmH3bNIA6m
	9pBKgLeDIeZxrYJitLGuHFqYdsI6b21BAf9hQexguR8c2Tp/yFIMr8pYqgB/kJ0wn2eof7Cliz9
	yynNUW1pq7uveX69dgtc5iovvICHEZ9jz8q7hrjFkvEIMZZx8iFNYgSt1MLTEgTlf4xNV1ZJ6gR
	n9JmiZNXJWGQ8Vn7uNjs2jHGmCEXCz3oW7Vk9XGpGEtNVYgO086JVzOq6QGvAhBtqdOGXSngTuk
	Lr0xShNQtsrzek7ZnaLsT3zRDnus8ghWOQQdL087xI3LX7ZZjR2eTD7xEDHaD2RJUBf7CgbRO20
	Uw5H6xvO6pHDxoCueQON2Ug==
X-Received: by 2002:a05:701a:cc9e:20b0:1ba:e55e:a51f with SMTP id a92af1059eb24-1c8b5ef9b12mr16650649c88.8.1798343241681;
        Sat, 26 Dec 2026 19:47:21 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm69571694c88.9.2026.12.26.19.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:47:21 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net] net: mscc: ocelot: allow a VLAN filtering change on a port with a PVID
Date: Sat, 26 Dec 2026 19:47:17 -0800
Message-ID: <20261227034717.634666-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_port_vlan_filtering() returns -EBUSY while a VCAP IS1 filter of
the port replaces the VID, because a "tc ... action vlan modify" rule
works only on a VLAN-aware port. Since the commit in the Fixes tag,
ocelot_update_vlan_reclassify_rule() adds such a filter itself for each
VLAN-aware port with a PVID, and deletes it when the port becomes
VLAN-unaware. The test also counts that filter, so a VLAN-aware port
with a PVID cannot become VLAN-unaware:

- "ip link set br0 type bridge vlan_filtering 0" on a bridge with a
  default PVID fails for a felix port with "Cannot change VLAN state
  with vlan modify rules active". For an ocelot port,
  ocelot_port_attr_set() drops the error, so the bridge stops VLAN
  filtering while the port stays VLAN-aware in the switch.
- A VLAN-aware ocelot port outside a bridge cannot join a bridge with a
  default PVID, because the VLAN replay of the join adds the filter
  before ocelot_switchdev_sync() changes the VLAN state. A port is in
  that state after a bridge leave at which a tc vlan modify rule made
  the VLAN filtering change fail.

test_vlan_ingress_modify() in
tools/testing/selftests/drivers/net/ocelot/tc_flower_chains.sh runs the
failing "vlan_filtering 0" command at its end, on a bridge with the
default PVID, but does not check its result.

Count only the filters that tc added, which have id.tc_offload set. The
other IS1 filter of the driver, the tag_8021q untagging rule of felix,
does not replace the VID.

Discovered by an AI code review agent (Claude Code) reading the source.
Not triggered and not reproduced. Compiled only (x86_64, W=1, sparse);
no ocelot or felix hardware. Claude Code wrote the change and this
changelog under my direction; I reviewed both.

Fixes: 36dd1141be70 ("net: mscc: ocelot: treat 802.1ad tagged traffic as 802.1Q-untagged")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 90d57eb6e419..b8d20e12bfd8 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -756,6 +756,7 @@ int ocelot_port_vlan_filtering(struct ocelot *ocelot, int port,
 
 	list_for_each_entry(filter, &block->rules, list) {
 		if (filter->ingress_port_mask & BIT(port) &&
+		    filter->id.tc_offload &&
 		    filter->action.vid_replace_ena) {
 			NL_SET_ERR_MSG_MOD(extack,
 					   "Cannot change VLAN state with vlan modify rules active");

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.43.0

