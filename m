Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950447;
	b=kWbuOCQGkqdOlTYSL4td7ZguEpwPy09sK9Bp0APPORma0cqhgO8oY/TOQ72Yhs1aGqRP
	 BCnesOvxjFeHXPGIPuMr+l8nqnlZrgoLIHjQDCbDVEFhU3SO9xXG1RLFVihuwXumVdTqV
	 CwgcWp4rHqxi2XzQ5QCTYQxAwL8VvSsX6AGr6VZb/meT4KyOvKhLsOBiVONEwIM/9gpDf
	 yjxDfuNiu/8+FNJ5eALOSX6R1XpEnA0LA2c3BAbahaondNfRkyFQvHP9AFKdN6Pw97FyK
	 BpnW8nL/pY2jOyt7FuHRAOUStW5KJRYBiGKGSPMqYByrBpOx9xmrCKlfLA5+SoKxWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mWa+MhxKaybmSzN/NxmNU3jkYssURaj4T3UayKrvwl0=;
	b=cae9xEY98YVigDP9UwTTwm8uEiDt25P6R4zlKTmsDjDjwyNvF1dWCKJFE6AOviQVHmZk
	 CGEBnKmkWJqRn/SU6iM4Xn0E2iM6QYttFpO5ZCA8h+x2RlTMtmxZQ/0C6ixjCmd0P+2l5
	 3/DzS3Pw5WkE8C+RlCNKESV0h5jZ5JD28G0LPchYTJxE1Jjq4bGq02vfmIBO5/SJr6qe4
	 KyzFuPBEMUWdYEsWLmH52m0NrPj157Eka4oZnNgmq2fMP67J+XCWqgEcHzBDiqo2fDZCi
	 UZPtPplj30HLriOhhbaLSlwiJB67ILEkP+LhbORe6YS/B+wYbOu7Btu45EJ1AhpB+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbcghwDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17F6606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbcghwDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17961F0092B;
	Fri, 11 Dec 2026 00:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950446;
	bh=mWa+MhxKaybmSzN/NxmNU3jkYssURaj4T3UayKrvwl0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lbcghwDf9SDhiLBC9EhRNBhJgL47iCogjCD5M25Q+OUzH49fMfGd1RV4SbXQ4DvKA
	 KQG8F02XClub8ja8vLfDwnkTXzAApzpK1d+NlSuO7lfQOsYmFzyPKYABaXPtFgYvMp
	 VyM7e6Br1uzxdgtxe+VSeMK23cQbg2OwoZynkZAOU3AoeL2DWkPGIH/5Fv3mCv8r41
	 PQMd2apFf3Yx6J/RK/ylJKB3/0pV1EKEODXBwyhpz9CnVXc0Awym+z3Mum8eIbq793
	 iBKySMwZ+EtqW5Kq1do0oulUFVTVoJwWboaEsxvrltwEaQPbQh7Yn5KjYcuQIdEE7L
	 LmhaeEliZWQoA==
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
From: netdev-bot+sashiko@kernel.org
To: daniel.machon@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, haoxiang_li2024@163.com,
 jensemil.schulzostergaard@microchip.com
Date: Fri, 11 Dec 2026 00:54:05 +0000
Message-ID: <179695044522.3148.5053502698543541570@kernel.org>
In-Reply-To: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Joining a sparx5/lan969x port to a bridge can now fail when the
  multicast PGID table is full.

--

net: sparx5/lan969x: remove MDB entries on last bridge leave

This patch flushes all driver MDB entries when the last port leaves the
bridge. It also ignores MDB adds and deletes while no bridge is offloaded,
which fixes a NULL dereference of hw_bridge_dev in
sparx5_handle_port_mdb_del(). To restore host groups after the flush, it
passes the blocking notifier block to switchdev_bridge_port_offload(), so
the bridge replays its MDB when a port joins.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> index 322806fbfe2bb..b63117d7a9805 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c

[ ... ]

> @@ -207,7 +231,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
>  
>  	set_bit(port->portno, sparx5->bridge_mask);
>  
> -	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> +	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> +					    &sparx5->switchdev_blocking_nb,
>  					    false, extack);
>  	if (err)
>  		goto err_switchdev_offload;

[Severity: High]
Can a port now fail to join the bridge because the multicast PGID area is
full?

With blocking_nb set, the bridge replays its MDB into the driver
synchronously during the join:

sparx5_port_bridge_join()
  switchdev_bridge_port_offload()
    br_switchdev_port_offload()
      nbp_switchdev_sync_objs()
        br_switchdev_mdb_replay()
          sparx5_switchdev_blocking_event()
            sparx5_handle_port_obj_add()
              sparx5_handle_port_mdb_add()
                sparx5_alloc_mdb_entry()
                  sparx5_pgid_alloc_mcast()

Each replayed host group that has no sparx5_mdb_entry yet needs a PGID.
sparx5_pgid_alloc_mcast() returns -EBUSY once every PGID between
PGID_MCAST_START and n_pgids is in use. n_pgids is 2113 on sparx5 and 1054
on lan969x. The entry allocation can also return -ENOMEM.

br_switchdev_mdb_replay() only filters out -EOPNOTSUPP:

net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
    ...
		err = br_switchdev_mdb_replay_one(nb, dev,
						  SWITCHDEV_OBJ_PORT_MDB(obj),
						  action, ctx, extack);
		if (err == -EOPNOTSUPP)
			err = 0;
		if (err)
			goto out_free_mdb;
    ...
}

So nbp_switchdev_sync_objs() returns the error and
br_switchdev_port_offload() undoes the offload. sparx5_port_bridge_join()
then fails, and so does "ip link set <port> master br0".

Before this patch blocking_nb was NULL, so br_switchdev_mdb_replay()
returned 0 right away. Running out of PGIDs then only made some deferred
MDB adds fail. It never blocked a port join.

There are a couple of ways to hit this:

- After sparx5_mdb_flush() runs on the last leave, the first port to
  rejoin needs a new PGID for every host group the bridge kept. The
  bridge allows up to hash_max groups (4096 by default), which is more
  than the PGID area can hold.

- If the PGID area is full and the bridge holds even one host group that
  the driver could not offload earlier, every later port join would get
  -EBUSY on that group.

Host-joined groups are created from local IGMP/MLD reports sent through
br0 (br_dev_xmit() -> br_multicast_rcv()). With snooping enabled, which is
the default, an unprivileged user joining multicast groups on br0 could
fill the table and stop switch ports from being added to the bridge.

Should the replayed host group adds tolerate PGID or memory exhaustion, so
that the join itself is not blocked? The commit message describes the
replay only as a way to restore the flushed host groups. Could it also
mention that a bridge join can now fail when MDB offload resources run
out?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645%40microchip.com
